// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR tone-map 3D LUT builder join for larp-more-better.
// Replaces the per-texel body of the 64^3 TonemapOnly compute builders when
// a non-Vanilla tone mapper (Vanilla+, PhotopicDRT, PsychoV-37, SDR) is active,
// avoiding per-pixel tone mapping in PS_Composite.

#include "aces.hlsli"
#include "color_spaces.hlsli"
#include "config.hlsli"
#include "photopic_drt.hlsli"
#include "psychov.hlsli"
#include "quasilog.hlsli"
#include "vanilla_plus.hlsli"

float3 larp_lut_sanitize(float3 c) {
  c.x = isfinite(c.x) ? max(c.x, 0.f) : 0.f;
  c.y = isfinite(c.y) ? max(c.y, 0.f) : 0.f;
  c.z = isfinite(c.z) ? max(c.z, 0.f) : 0.f;
  return c;
}

float3 larp_hdr_lut_join(uint3 tid, bool gamut_compress, ByteAddressBuffer params_buf, ByteAddressBuffer lut_buf) {
  float coding_x = asfloat(lut_buf.Load(0));
  float3 coord = float3(tid) * coding_x;
  float3 scene = max(1e-12f, quasilog::Decode(coord));

  // Game tone-map parameter buffer byte offsets (matching the builder's inputs).
  float raw_surround = asfloat(params_buf.Load(288));
  float surround_gamma = (isfinite(raw_surround) && raw_surround > 0.f) ? raw_surround : 0.9811f;
  float odt_sat = asfloat(params_buf.Load(308));
  bool use_lum_only = params_buf.Load(316) != 0u;
  float lum_only_blend = asfloat(params_buf.Load(284));
  float red_mod = asfloat(params_buf.Load(320));
  float glow = asfloat(params_buf.Load(324));
  float chroma_boost = asfloat(params_buf.Load(332));
  float2 chroma_range = asfloat(params_buf.Load2(336));
  float2 shadow_range = asfloat(params_buf.Load2(344));
  float2 highlight_range = asfloat(params_buf.Load2(352));
  float intensity_floor = asfloat(params_buf.Load(364));

  int tm = (int)round(larp_tone_map_type);
  float diffuse_white = clamp(larp_diffuse_white_nits, 40.f, 1000.f);
  float peak_nits = max(larp_peak_white_nits, diffuse_white + 1.f);
  float exposure = max(larp_exposure, 0.f);
  static const float ACES_ODT_SAT = 0.93f;
  static const float SDR_REFERENCE_NITS = 4.8f;
  static const float CHROMA_NITS_SCALE = 100.f / 48.f;

  float3 aces = renodx::color::Ap0FromBT709(scene);
  if (gamut_compress && tm != 2 && tm != 3) {
    float3 limits = asfloat(lut_buf.Load3(16));
    float3 thresholds = asfloat(lut_buf.Load3(28));
    float exponent = asfloat(lut_buf.Load(40));
    float3 ap1_gc = ApplyAcesGamutCompression(mul(renodx::color::AP0_TO_AP1_MAT, aces), limits, thresholds, exponent);
    aces = mul(renodx::color::AP1_TO_AP0_MAT, ap1_gc);
  }

  float3 linear_cv = 0.f;
  if (tm == 2) {
    // PhotopicDRT
    photopic_drt::Config drt = photopic_drt::CreateConfig();
    drt.anchor_out = pow(vanilla_plus::MID_Y / vanilla_plus::SDR_WHITE, surround_gamma);
    drt.peak = max(peak_nits / diffuse_white, drt.anchor_out + 1e-6f);
    drt.exposure = exposure;
    drt.contrast = vanilla_plus::MID_SLOPE * surround_gamma * max(larp_contrast, 1e-4f);
    drt.highlights = max(larp_highlights, 1e-4f);
    drt.shadows = 0.92f * clamp(larp_shadows, 0.f, 2.f);
    drt.flare = clamp(larp_flare, 0.f, 1.5f);
    drt.white_clip = quasilog::Decode(1.f);
    drt.saturation = 0.87f * (odt_sat / ACES_ODT_SAT) * max(larp_saturation, 0.f);
    drt.blowout = clamp(larp_blowout, 0.f, 1.f);
    if (larp_gamut_to_xyz_11 > 0.f) {
      drt.gamut_to_xyz = float3x3(
          larp_gamut_to_xyz_00, larp_gamut_to_xyz_01, larp_gamut_to_xyz_02,
          larp_gamut_to_xyz_10, larp_gamut_to_xyz_11, larp_gamut_to_xyz_12,
          larp_gamut_to_xyz_20, larp_gamut_to_xyz_21, larp_gamut_to_xyz_22);
    } else {
      drt.gamut_to_xyz = photopic_drt::gamut::BT2020;
    }
    float3 tonemapped = vanilla_plus::SDR_WHITE * photopic_drt::ApplyAP1(mul(renodx::color::AP0_TO_AP1_MAT, aces), drt);
    tonemapped = ApplyAcesChromaBoostICtCp(
        tonemapped, chroma_boost, chroma_range, shadow_range, highlight_range,
        SDR_REFERENCE_NITS, CHROMA_NITS_SCALE, intensity_floor);
    linear_cv = tonemapped / vanilla_plus::SDR_WHITE;
  } else if (tm == 3) {
    // PsychoV-37
    psychov::Config pv = psychov::CreateMatchedConfig(
        peak_nits / diffuse_white,
        QUASI_LOG_GRAY,
        QUASI_LOG_GRAY,
        pow(vanilla_plus::MID_Y / vanilla_plus::SDR_WHITE, surround_gamma),
        vanilla_plus::MID_SLOPE * surround_gamma,
        exposure,
        larp_highlights,
        larp_shadows,
        larp_contrast,
        (odt_sat / ACES_ODT_SAT) * larp_saturation);
    static const float3x3 AP0_TO_BT709_MAT = mul(renodx::color::AP1_TO_BT709_MAT, renodx::color::AP0_TO_AP1_MAT);
    float3 bt709 = psychov::ApplyToneMap(mul(AP0_TO_BT709_MAT, aces), pv);
    float3 tonemapped = mul(renodx::color::BT709_TO_AP1_MAT, vanilla_plus::SDR_WHITE * bt709);
    tonemapped = ApplyAcesChromaBoostICtCp(
        tonemapped, chroma_boost, chroma_range, shadow_range, highlight_range,
        SDR_REFERENCE_NITS, CHROMA_NITS_SCALE, intensity_floor);
    linear_cv = tonemapped / vanilla_plus::SDR_WHITE;
  } else {
    // 1: Vanilla+, 4: SDR (48-nit ACES 1.0 clipped to BT.709)
    aces *= exposure;
    bool use_sdr = (tm == 4);
    float3 rrt = ApplyAcesRrt(aces, use_sdr, glow, red_mod);
    if (!use_sdr) {
      vanilla_plus::Curve curve = vanilla_plus::CreateCurve(peak_nits, diffuse_white, surround_gamma);
      float3 mapped = float3(
          vanilla_plus::ApplyToneScale(rrt.r, curve),
          vanilla_plus::ApplyToneScale(rrt.g, curve),
          vanilla_plus::ApplyToneScale(rrt.b, curve));
      if (use_lum_only) {
        float y = renodx::color::Ap1Luminance(rrt);
        float3 lum_scaled = rrt * (vanilla_plus::ApplyToneScale(y, curve) / max(y, 1e-8f));
        mapped = max(0.f, lerp(mapped, lum_scaled, lum_only_blend));
      }
      mapped = ApplyAcesChromaBoostICtCp(
          mapped, chroma_boost, chroma_range, shadow_range, highlight_range,
          SDR_REFERENCE_NITS, CHROMA_NITS_SCALE, intensity_floor);
      linear_cv = ApplyAcesOdtSurroundAndSat(mapped / vanilla_plus::SDR_WHITE, surround_gamma, odt_sat);
    } else {
      float3 mapped = float3(
          SegmentedSplineC9Fwd48Nits(rrt.r, C9_48_NITS_COEFS_HIGH, C9_48_NITS_LOG_MAX_X, C9_48_NITS_SLOPE_HIGH),
          SegmentedSplineC9Fwd48Nits(rrt.g, C9_48_NITS_COEFS_HIGH, C9_48_NITS_LOG_MAX_X, C9_48_NITS_SLOPE_HIGH),
          SegmentedSplineC9Fwd48Nits(rrt.b, C9_48_NITS_COEFS_HIGH, C9_48_NITS_LOG_MAX_X, C9_48_NITS_SLOPE_HIGH));
      if (use_lum_only) {
        float y = renodx::color::Ap1Luminance(rrt);
        float y_mapped = SegmentedSplineC9Fwd48Nits(y, C9_48_NITS_COEFS_HIGH, C9_48_NITS_LOG_MAX_X, C9_48_NITS_SLOPE_HIGH);
        mapped = max(vanilla_plus::SDR_BLACK, lerp(mapped, rrt * (y_mapped / max(y, 1e-8f)), lum_only_blend));
      }
      mapped = ApplyAcesChromaBoostICtCp(
          mapped, chroma_boost, chroma_range, shadow_range, highlight_range,
          SDR_REFERENCE_NITS, CHROMA_NITS_SCALE, intensity_floor);
      linear_cv = ApplyAcesOdtSurroundAndSat(
          (mapped - vanilla_plus::SDR_BLACK) / (vanilla_plus::SDR_WHITE - vanilla_plus::SDR_BLACK),
          surround_gamma, odt_sat);
      float3 xyz_d65 = mul(renodx::color::D60_TO_D65_MAT, mul(renodx::color::AP1_TO_XYZ_MAT, linear_cv));
      float3 bt709 = saturate(mul(renodx::color::XYZ_TO_BT709_MAT, xyz_d65));
      linear_cv = mul(renodx::color::BT709_TO_AP1_MAT, bt709);
    }
  }

  return larp_lut_sanitize(linear_cv * diffuse_white);
}
