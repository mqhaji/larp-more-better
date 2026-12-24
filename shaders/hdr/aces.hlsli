#ifndef LARP_HDR_ACES_HLSLI_
#define LARP_HDR_ACES_HLSLI_

/*
 * Copyright (C) 2026 Musa Haji
 * SPDX-License-Identifier: MIT
 */

#include "color_spaces.hlsli"

// Minimal ACES 1.0 RRT / ODT and ACES 1.3 gamut-compression helpers for the
// clean-room HDR join. Spline lookups use explicit scalar structs and if/else
// selection so DXC emits pure SSA with zero alloca/getelementptr instructions.
static const float HALF_NORMAL_MIN = 6.103515625e-05f;  // 2^-14
static const float HALF_MAX = 65504.f;

static const float3x3 ACES_RRT_SAT_MAT = float3x3(
    0.9708890f, 0.0269633f, 0.00214758f,
    0.0108892f, 0.9869630f, 0.00214758f,
    0.0108892f, 0.0269633f, 0.96214800f);

static const float3x3 ACES_SPLINE_M = float3x3(
    0.5f, -1.0f, 0.5f,
    -1.0f, 1.0f, 0.0f,
    0.5f, 0.5f, 0.0f);

struct SplineCoefs9 {
  float c0;
  float c1;
  float c2;
  float c3;
  float c4;
  float c5;
  float c6;
  float c7;
  float c8;
};

float3 SelectSplineTriplet9(SplineCoefs9 c, int j) {
  if (j == 0) return float3(c.c0, c.c1, c.c2);
  if (j == 1) return float3(c.c1, c.c2, c.c3);
  if (j == 2) return float3(c.c2, c.c3, c.c4);
  if (j == 3) return float3(c.c3, c.c4, c.c5);
  if (j == 4) return float3(c.c4, c.c5, c.c6);
  if (j == 5) return float3(c.c5, c.c6, c.c7);
  return float3(c.c6, c.c7, c.c8);
}

float AcesLog10(float x) {
  return log10(x > 0.f ? x : HALF_NORMAL_MIN);
}

float Rgb2Yc(float3 rgb) {
  const float yc_radius_weight = 1.75f;
  float r = rgb.r;
  float g = rgb.g;
  float b = rgb.b;
  float chroma = sqrt(max(b * (b - g) + g * (g - r) + r * (r - b), 0.f));
  return (b + g + r + yc_radius_weight * chroma) / 3.f;
}

float Rgb2Saturation(float3 rgb) {
  float minrgb = min(min(rgb.r, rgb.g), rgb.b);
  float maxrgb = max(max(rgb.r, rgb.g), rgb.b);
  return (max(maxrgb, 1e-10f) - max(minrgb, 1e-10f)) / max(maxrgb, 1e-2f);
}

float SigmoidShaper(float x) {
  float t = max(1.f - abs(0.5f * x), 0.f);
  float y = 1.f + float(sign(x)) * (1.f - t * t);
  return 0.5f * y;
}

float GlowFwd(float yc_in, float glow_gain_in, float glow_mid) {
  if (yc_in <= (2.f / 3.f) * glow_mid) return glow_gain_in;
  if (yc_in >= 2.f * glow_mid) return 0.f;
  return glow_gain_in * (glow_mid / yc_in - 0.5f);
}

float Rgb2Hue(float3 rgb) {
  const float aces_pi = 3.14159265359f;
  float hue = 0.f;
  if (!(rgb.r == rgb.g && rgb.g == rgb.b)) {
    hue = (180.f / aces_pi) * atan2(sqrt(3.f) * (rgb.g - rgb.b), 2.f * rgb.r - rgb.g - rgb.b);
  }
  if (hue < 0.f) hue += 360.f;
  return clamp(hue, 0.f, 360.f);
}

float CenterHue(float hue, float center_h) {
  float hue_centered = hue - center_h;
  if (hue_centered < -180.f) {
    hue_centered += 360.f;
  } else if (hue_centered > 180.f) {
    hue_centered -= 360.f;
  }
  return hue_centered;
}

float3 XYZToXyY(float3 xyz) {
  float divisor = xyz.x + xyz.y + xyz.z;
  if (divisor == 0.f) divisor = 1e-10f;
  return float3(xyz.x / divisor, xyz.y / divisor, xyz.y);
}

float3 XyYToXYZ(float3 xy_y) {
  float inv_y = 1.f / max(xy_y.y, 1e-10f);
  return float3(xy_y.x * xy_y.z * inv_y, xy_y.z, (1.f - xy_y.x - xy_y.y) * xy_y.z * inv_y);
}

float CubicBasisShaper(float x, float w) {
  if (!(x > -0.5f * w && x < 0.5f * w)) return 0.f;

  float knot_coord = (x + 0.5f * w) * 4.f / w;
  int j = int(knot_coord);
  float t = knot_coord - j;
  float t2 = t * t;
  float t3 = t2 * t;

  float y = 0.f;
  if (j == 3) {
    y = -t3 / 6.f + t2 / 2.f - t / 2.f + 1.f / 6.f;
  } else if (j == 2) {
    y = t3 / 2.f - t2 + 2.f / 3.f;
  } else if (j == 1) {
    y = -t3 / 2.f + t2 / 2.f + t / 2.f + 1.f / 6.f;
  } else if (j == 0) {
    y = t3 / 6.f;
  }
  return y * 1.5f;
}

float3 ApplyAcesGamutCompression(float3 rgb, float3 limits, float3 thresholds, float exponent) {
  float ach = max(max(rgb.r, rgb.g), rgb.b);
  float3 dist = ach != 0.f ? (ach - rgb) / abs(ach) : 0.f;

  float3 scale = (limits - thresholds) / pow(pow((1.f - thresholds) / (limits - thresholds), -exponent) - 1.f, 1.f / exponent);
  float3 normalized = (dist - thresholds) / scale;
  float3 compressed = thresholds + scale * normalized / pow(1.f + pow(max(normalized, 0.f), exponent), 1.f / exponent);
  dist = select(dist < thresholds, dist, compressed);

  return ach - dist * abs(ach);
}

// ACES 1.0 RRT tone scale (segmented_spline_c5_fwd with the RRT parameters).
float SegmentedSplineC5Fwd(float x) {
  static const float LOG_MIN_X = log10(0.18f * exp2(-15.f));  // minPoint (0.18 * 2^-15, 0.0001)
  static const float LOG_MID_X = log10(0.18f);                // midPoint (0.18, 4.8)
  static const float LOG_MAX_X = log10(0.18f * exp2(18.f));   // maxPoint (0.18 * 2^18, 10000)

  float log_x = AcesLog10(x);
  float log_y;
  if (log_x <= LOG_MIN_X) {
    log_y = log10(0.0001f);
  } else if (log_x < LOG_MAX_X) {
    bool is_below_mid = log_x < LOG_MID_X;
    float knot_coord = is_below_mid ? 3.f * (log_x - LOG_MIN_X) / (LOG_MID_X - LOG_MIN_X)
                                    : 3.f * (log_x - LOG_MID_X) / (LOG_MAX_X - LOG_MID_X);
    int j = int(knot_coord);
    float t = knot_coord - j;
    float3 cf;
    if (is_below_mid) {
      if (j == 0) {
        cf = float3(-4.0f, -4.0f, -3.1573765773f);
      } else if (j == 1) {
        cf = float3(-4.0f, -3.1573765773f, -0.4852499958f);
      } else {
        cf = float3(-3.1573765773f, -0.4852499958f, 1.8477324706f);
      }
    } else {
      if (j == 0) {
        cf = float3(-0.7185482425f, 2.0810307172f, 3.6681241237f);
      } else if (j == 1) {
        cf = float3(2.0810307172f, 3.6681241237f, 4.0f);
      } else {
        cf = float3(3.6681241237f, 4.0f, 4.0f);
      }
    }
    log_y = dot(float3(t * t, t, 1.f), mul(ACES_SPLINE_M, cf));
  } else {
    log_y = log10(10000.f);
  }
  return pow(10.f, log_y);
}

static const SplineCoefs9 C9_48_NITS_COEFS_HIGH = {
    0.5154386965f, 0.8470437783f, 1.1358000000f, 1.3802000000f, 1.5197000000f,
    1.5985000000f, 1.6467000000f, 1.6746091357f, 1.6878733390f};
static const SplineCoefs9 C9_48_NITS_COEFS_LOW = {
    -1.6989700043f, -1.6989700043f, -1.4779000000f, -1.2291000000f, -0.8648000000f,
    -0.4480000000f, 0.0051800000f, 0.4511080334f, 0.9113744414f};
static const float C9_48_NITS_LOG_MAX_X = log10(SegmentedSplineC5Fwd(0.18f * exp2(6.5f)));
static const float C9_48_NITS_SLOPE_HIGH = 0.04f;

float SegmentedSplineC9Fwd48Nits(float x, SplineCoefs9 coefs_high, float log_max_x, float slope_high) {
  float log_min_x = log10(SegmentedSplineC5Fwd(0.18f * exp2(-6.5f)));
  float log_mid_x = log10(SegmentedSplineC5Fwd(0.18f));

  float log_x = AcesLog10(x);
  float log_y;
  if (log_x <= log_min_x) {
    log_y = log10(0.02f);
  } else if (log_x < log_max_x) {
    bool is_below_mid = log_x < log_mid_x;
    float knot_coord = is_below_mid ? 7.f * (log_x - log_min_x) / (log_mid_x - log_min_x)
                                    : 7.f * (log_x - log_mid_x) / (log_max_x - log_mid_x);
    int j = int(knot_coord);
    float t = knot_coord - j;
    float3 cf = is_below_mid ? SelectSplineTriplet9(C9_48_NITS_COEFS_LOW, j)
                             : SelectSplineTriplet9(coefs_high, j);
    log_y = dot(float3(t * t, t, 1.f), mul(ACES_SPLINE_M, cf));
  } else {
    log_y = slope_high * (log_x - log_max_x) + 0.5f * (coefs_high.c7 + coefs_high.c8);
  }
  return pow(10.f, log_y);
}

// ACES 1.0 RRT returning AP1 directly (both Vanilla+ and SDR consume AP1).
float3 ApplyAcesRrt(float3 aces, bool apply_c5, float glow_scale, float red_mod_scale) {
  static const float RRT_GLOW_GAIN = 0.05f;
  static const float RRT_GLOW_MID = 0.08f;
  static const float RRT_RED_SCALE = 0.82f;
  static const float RRT_RED_PIVOT = 0.03f;
  static const float RRT_RED_HUE = 0.f;
  static const float RRT_RED_WIDTH = 135.f;

  float saturation = Rgb2Saturation(aces);
  float glow_gain = RRT_GLOW_GAIN * SigmoidShaper((saturation - 0.4f) / 0.2f);
  float glow = GlowFwd(Rgb2Yc(aces), glow_gain, RRT_GLOW_MID);
  aces *= 1.f + glow * glow_scale;

  float hue = CenterHue(Rgb2Hue(aces), RRT_RED_HUE);
  float hue_weight = CubicBasisShaper(hue, RRT_RED_WIDTH);
  aces.r += hue_weight * saturation * (RRT_RED_PIVOT - aces.r) * (1.f - RRT_RED_SCALE) * red_mod_scale;
  aces = max(aces, 0.f);

  float3 rgb = clamp(mul(renodx::color::AP0_TO_AP1_MAT, aces), 0.f, HALF_MAX);
  rgb = mul(ACES_RRT_SAT_MAT, rgb);

  if (apply_c5) {
    rgb = float3(
        SegmentedSplineC5Fwd(rgb.r),
        SegmentedSplineC5Fwd(rgb.g),
        SegmentedSplineC5Fwd(rgb.b));
  }
  return rgb;
}

static const float3x3 BT2020_TO_ICTCP_LMS_MAT = float3x3(
    1688.f / 4096.f, 2146.f / 4096.f, 262.f / 4096.f,
    683.f / 4096.f, 2951.f / 4096.f, 462.f / 4096.f,
    99.f / 4096.f, 309.f / 4096.f, 3688.f / 4096.f);
static const float3x3 ICTCP_LMS_TO_BT2020_MAT = float3x3(
    3.4366066943f, -2.5064521187f, 0.0698454243f,
    -0.7913295556f, 1.9836004518f, -0.1922708962f,
    -0.0259498997f, -0.0989137147f, 1.1248636144f);
static const float3x3 PQ_LMS_TO_ICTCP_MAT = float3x3(
    2048.f / 4096.f, 2048.f / 4096.f, 0.f,
    6610.f / 4096.f, -13613.f / 4096.f, 7003.f / 4096.f,
    17933.f / 4096.f, -17390.f / 4096.f, -543.f / 4096.f);
static const float3x3 ICTCP_TO_PQ_LMS_MAT = float3x3(
    1.0000000000f, 0.0086090370f, 0.1110296250f,
    1.0000000000f, -0.0086090370f, -0.1110296250f,
    1.0000000000f, 0.5600313357f, -0.3206271750f);

static const float PQ_M1 = 2610.f / 16384.f;
static const float PQ_M2 = 128.f * (2523.f / 4096.f);
static const float PQ_C1 = 3424.f / 4096.f;
static const float PQ_C2 = 32.f * (2413.f / 4096.f);
static const float PQ_C3 = 32.f * (2392.f / 4096.f);

float PqEncode1Nit(float nits) {
  float y_m1 = pow(max(nits, 0.f) * (1.f / 10000.f), PQ_M1);
  return pow((PQ_C1 + PQ_C2 * y_m1) / (1.f + PQ_C3 * y_m1), PQ_M2);
}

float3 PqEncode1Nit(float3 nits) {
  float3 y_m1 = pow(max(nits, 0.f) * (1.f / 10000.f), PQ_M1);
  return pow((PQ_C1 + PQ_C2 * y_m1) / (1.f + PQ_C3 * y_m1), PQ_M2);
}

float3 PqDecode1Nit(float3 pq) {
  float3 e_m12 = pow(pq, 1.f / PQ_M2);
  return pow(max(0.f, e_m12 - PQ_C1) / (PQ_C2 - PQ_C3 * e_m12), 1.f / PQ_M1) * 10000.f;
}

float3 ApplyAcesChromaBoostICtCp(
    float3 ap1,
    float chroma_boost,
    float2 chroma_range,
    float2 shadow_range,
    float2 highlight_range,
    float reference_nits,
    float chroma_nits_scale,
    float intensity_floor_frac) {
  if (!(chroma_boost > 0.f)) return ap1;

  float3 bt2020 = mul(renodx::color::XYZ_TO_BT2020_MAT, mul(renodx::color::AP1_TO_XYZ_MAT, ap1));
  float3 lms = max(0.f, mul(BT2020_TO_ICTCP_LMS_MAT, bt2020) * chroma_nits_scale);
  float3 ictcp = mul(PQ_LMS_TO_ICTCP_MAT, PqEncode1Nit(lms));

  float log_y = log2(max(1e-8f, renodx::color::Ap1Luminance(ap1)) / reference_nits);
  float luminance_mask = smoothstep(shadow_range.x, shadow_range.y, log_y)
                         * (1.f - smoothstep(highlight_range.x, highlight_range.y, log_y));

  float intensity_floor = intensity_floor_frac * PqEncode1Nit(max(reference_nits * chroma_nits_scale, 0.f));
  float chroma = length(ictcp.yz) / max(max(ictcp.x, intensity_floor), 1e-4f);
  float chroma_mask = 1.f - smoothstep(chroma_range.x, chroma_range.y, chroma);

  ictcp.yz *= 1.f + chroma_boost * luminance_mask * chroma_mask;

  float3 pq_lms = saturate(mul(ICTCP_TO_PQ_LMS_MAT, ictcp));
  float3 bt2020_out = mul(ICTCP_LMS_TO_BT2020_MAT, PqDecode1Nit(pq_lms));
  return mul(renodx::color::XYZ_TO_AP1_MAT, mul(renodx::color::BT2020_TO_XYZ_MAT, bt2020_out)) / chroma_nits_scale;
}

float3 ApplyAcesOdtSurroundAndSat(float3 rgb, float surround_gamma, float odt_sat) {
  float3 xy_y = XYZToXyY(mul(renodx::color::AP1_TO_XYZ_MAT, rgb));
  xy_y.z = pow(max(0.f, xy_y.z), surround_gamma);
  rgb = mul(renodx::color::XYZ_TO_AP1_MAT, XyYToXYZ(xy_y));
  return lerp(renodx::color::Ap1Luminance(rgb).xxx, rgb, odt_sat);
}

#endif  // LARP_HDR_ACES_HLSLI_
