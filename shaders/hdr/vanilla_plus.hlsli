#ifndef LARP_HDR_VANILLA_PLUS_HLSLI_
#define LARP_HDR_VANILLA_PLUS_HLSLI_

/*
 * Copyright (C) 2026 Musa Haji
 * SPDX-License-Identifier: MIT
 */

#include "aces.hlsli"
#include "quasilog.hlsli"

// Vanilla+: SDR's tone scale (c5 + 48-nit c9 - black) with a toe instead of
// the black crush and the top at Peak Brightness. Takes the RRT's input and
// returns the 48-nit ODT's units, where 48 shows at Diffuse White.
namespace vanilla_plus {
static const float SDR_BLACK = 0.02f;
static const float SDR_MID = 4.8f;
static const float SDR_WHITE = 48.f;
static const float SDR_MAX_STOP = 6.5f;

static const float MID_Y = (SDR_MID - SDR_BLACK) * SDR_WHITE / (SDR_WHITE - SDR_BLACK);
static const float MID_SLOPE = 1.5565f;

static const float TOE_X = 0.18f * exp2(-4.5f);
static const float TOE_Y = 0.02813794f;
static const float TOE_SLOPE = 1.726351f;
static const float BLACK_NITS = 0.0001f;

static const float ACES_MAX_Y = 10000.f;
static const float ACES_MAX_STOP = 18.f;
static const float LUT_TOP_STOP = log2(quasilog::Decode(1.f) / QUASI_LOG_GRAY);

static const float KNOTS = 7.f;
static const float SDR_SLOPE = KNOTS * (C9_48_NITS_COEFS_HIGH.c1 - C9_48_NITS_COEFS_HIGH.c0);

struct Curve {
  SplineCoefs9 coefs_high;
  float log_max_x;
  float toe_black;
  float toe_power;
};

SplineCoefs9 ComputeHighCoefs(float mid_slope, float top_slope) {
  float ramp_slope = max((KNOTS - 0.5f * top_slope) / 6.5f, top_slope);
  float shape = min((mid_slope - ramp_slope) / (SDR_SLOPE - ramp_slope), 1.f);
  float log_mid = log10(SDR_MID);
  SplineCoefs9 coefs;
  coefs.c0 = lerp(ramp_slope * (0.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c0 - log_mid, shape);
  coefs.c1 = lerp(ramp_slope * (1.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c1 - log_mid, shape);
  coefs.c2 = lerp(ramp_slope * (2.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c2 - log_mid, shape);
  coefs.c3 = lerp(ramp_slope * (3.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c3 - log_mid, shape);
  coefs.c4 = lerp(ramp_slope * (4.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c4 - log_mid, shape);
  coefs.c5 = lerp(ramp_slope * (5.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c5 - log_mid, shape);
  coefs.c6 = lerp(ramp_slope * (6.f - 0.5f) / KNOTS, C9_48_NITS_COEFS_HIGH.c6 - log_mid, shape);
  coefs.c7 = 1.f - 0.5f * top_slope / KNOTS;
  coefs.c8 = 1.f + 0.5f * top_slope / KNOTS;
  return coefs;
}

float ConvertNitsToCurveY(float nits, float diffuse_white_nits, float surround_gamma) {
  return SDR_WHITE * pow(nits / diffuse_white_nits, 1.f / surround_gamma);
}

Curve CreateCurve(float peak_nits, float diffuse_white_nits, float surround_gamma) {
  Curve curve;
  curve.toe_black = ConvertNitsToCurveY(BLACK_NITS, diffuse_white_nits, surround_gamma);
  curve.toe_power = TOE_SLOPE * TOE_Y / (TOE_Y - curve.toe_black);

  float peak_y = ConvertNitsToCurveY(peak_nits, diffuse_white_nits, surround_gamma);
  float aces_stop = SDR_MAX_STOP + (ACES_MAX_STOP - SDR_MAX_STOP) * log10(peak_y / SDR_WHITE) / log10(ACES_MAX_Y / SDR_WHITE);
  float range = log10(lerp(SDR_BLACK, SDR_WHITE, peak_y / SDR_WHITE) / SDR_MID);
  float aces_span = log10(SegmentedSplineC5Fwd(0.18f * exp2(aces_stop)) / SDR_MID);
  float span = log10(SegmentedSplineC5Fwd(0.18f * exp2(min(aces_stop, LUT_TOP_STOP))) / SDR_MID);

  float top_slope = 0.f;
  if (span < aces_span) {
    SplineCoefs9 aces_coefs = ComputeHighCoefs(aces_span / range, 0.f);
    float knot = KNOTS * span / aces_span;
    int j = int(knot);
    float3 m = mul(ACES_SPLINE_M, SelectSplineTriplet9(aces_coefs, j));
    top_slope = (2.f * m.x * (knot - j) + m.y) * knot;
  }

  float log_mid = log10(SDR_MID);
  SplineCoefs9 c = ComputeHighCoefs(span / range, top_slope);
  c.c0 = log_mid + range * c.c0;
  c.c1 = log_mid + range * c.c1;
  c.c2 = log_mid + range * c.c2;
  c.c3 = log_mid + range * c.c3;
  c.c4 = log_mid + range * c.c4;
  c.c5 = log_mid + range * c.c5;
  c.c6 = log_mid + range * c.c6;
  c.c7 = log_mid + range * c.c7;
  c.c8 = log_mid + range * c.c8;
  curve.coefs_high = c;
  curve.log_max_x = log_mid + span;
  return curve;
}

float ApplyToneScale(float x, Curve curve) {
  if (x < TOE_X) return lerp(curve.toe_black, TOE_Y, pow(x / TOE_X, curve.toe_power));
  float y = SegmentedSplineC9Fwd48Nits(SegmentedSplineC5Fwd(x), curve.coefs_high, curve.log_max_x, 0.f);
  return (y - SDR_BLACK) * (SDR_WHITE / (SDR_WHITE - SDR_BLACK));
}
}  // namespace vanilla_plus

#endif  // LARP_HDR_VANILLA_PLUS_HLSLI_
