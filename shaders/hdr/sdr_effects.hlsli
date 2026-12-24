#ifndef LARP_HDR_SDR_EFFECTS_HLSLI_
#define LARP_HDR_SDR_EFFECTS_HLSLI_

// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room SDR-effects encoding/decoding (BT.709 gamma 2.4 with 1.0 at
// larp_diffuse_white_nits) so post-LUT vignette, film grain, scotopic shift,
// and screen overlay behave identically to SDR output.

#include "color_spaces.hlsli"
#include "config.hlsli"

float larp_sign_pow1(float x, float p) {
  float ax = abs(x);
  if (!(ax > 0.f) || !isfinite(x)) return 0.f;
  float r = pow(ax, p);
  return x < 0.f ? -r : r;
}

float3 larp_sign_pow(float3 x, float p) {
  return float3(larp_sign_pow1(x.x, p), larp_sign_pow1(x.y, p), larp_sign_pow1(x.z, p));
}

float3 larp_encode_for_sdr_effects(float3 ap1_nits) {
  float diffuse_white = clamp(larp_diffuse_white_nits, 40.f, 1000.f);
  return larp_sign_pow(mul(renodx::color::AP1_TO_BT709_MAT, ap1_nits) / diffuse_white, 1.f / 2.4f);
}

float3 larp_decode_from_sdr_effects(float3 encoded) {
  int tm = (int)round(larp_tone_map_type);
  float diffuse_white = clamp(larp_diffuse_white_nits, 40.f, 1000.f);
  if (tm == 4) encoded = saturate(encoded);
  return mul(renodx::color::BT709_TO_AP1_MAT, larp_sign_pow(encoded, 2.4f) * diffuse_white);
}

#endif  // LARP_HDR_SDR_EFFECTS_HLSLI_
