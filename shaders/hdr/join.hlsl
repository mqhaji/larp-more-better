// SPDX-License-Identifier: GPL-3.0-or-later
// Lightweight composite HDR join for larp-more-better.
// Tone mapping itself runs once per bake in the 64^3 TonemapOnly compute LUT
// builders (`lut_join.hlsl`). This pixel-shader join only handles:
//   - hdrshot calibration captures (tone map types 10 and 11),
//   - pre-tonemap scene grade strength blending (toward ungraded linear), and
//   - Vanilla pre-tonemap exposure adjustment (custom modes bake exposure into the LUT).

#include "color_spaces.hlsli"
#include "config.hlsli"
#include "quasilog.hlsli"
#include "sdr_effects.hlsli"

float3 larp_sanitize(float3 c) {
  c.x = isfinite(c.x) ? max(c.x, 0.f) : 0.f;
  c.y = isfinite(c.y) ? max(c.y, 0.f) : 0.f;
  c.z = isfinite(c.z) ? max(c.z, 0.f) : 0.f;
  return c;
}

float3 larp_hdr_join(float3 lut_result, float3 ungraded, float3 grade_log, float lut_scale, float lut_offset,
                     Texture3D<float4> lut, SamplerState lut_sampler, bool is_hdr, float2 position) {
  if (larp_flags <= 0.5f || !is_hdr) {
    return lut_result;
  }

  int tm = (int)round(larp_tone_map_type);

  // HDR calibration capture (hdrshot.rs): 10 = ungraded scene, 11 = graded scene.
  if (tm >= 10) {
    float3 ungraded_lin = larp_sanitize(ungraded);
    float3 graded_lin = larp_sanitize(QUASI_LOG_GRAY * exp2(grade_log) - QUASI_LOG_BLACK);
    float3 capture_bt709 = (tm == 10) ? ungraded_lin : graded_lin;
    float3 out_ap1 = mul(renodx::color::BT709_TO_AP1_MAT, capture_bt709) * 100.f;
    if (position.x < 4.f && position.y < 4.f) {
      out_ap1 = (tm == 10) ? float3(1000.f, 0.f, 0.f) : float3(0.f, 0.f, 1000.f);
    }
    return out_ap1;
  }

  float grade_strength = saturate(larp_color_grade_strength);
  float exposure = (tm == 0) ? max(larp_exposure, 0.f) : 1.f;
  float3 out_color = lut_result;
  if (abs(grade_strength - 1.f) > 1e-4f || abs(exposure - 1.f) > 1e-4f) {
    float3 ungraded_lin = larp_sanitize(ungraded);
    float3 graded_lin = larp_sanitize(QUASI_LOG_GRAY * exp2(grade_log) - QUASI_LOG_BLACK);
    float3 scene = (abs(grade_strength - 1.f) > 1e-4f)
                       ? max(lerp(ungraded_lin, graded_lin, grade_strength), 0.f)
                       : graded_lin;
    float3 code = saturate(quasilog::Encode(max(scene * exposure, 0.f)));
    out_color = lut.SampleLevel(lut_sampler, mad(lut_scale, code, lut_offset), 0.f).rgb;
  }
  return (tm >= 1 && tm <= 4) ? larp_encode_for_sdr_effects(out_color) : out_color;
}
