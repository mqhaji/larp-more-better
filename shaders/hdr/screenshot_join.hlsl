// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR-to-SDR screenshot tone-map join for larp-more-better.
// Normalizes the display-nit linear AP1 frame by diffuse white, rolls off
// highlights in the active tone mapper's working space toward peak ratio,
// adapts D60 -> D65 to BT.709, and encodes gamma 2.2.

#include "color_spaces.hlsli"
#include "config.hlsli"
#include "photopic_drt.hlsli"
#include "psychov.hlsli"
#include "vanilla_plus.hlsli"

float3 larp_c_infinity_rolloff_clipped(float3 color, float peak, float anchor, float strength, float clip) {
  float shoulder_range = peak - anchor;
  float clip_range = clip - anchor;
  float3 clipped_distance = min(max(color - anchor, 0.f), clip_range);
  float3 remaining_distance = clip_range - clipped_distance;
  float3 denom = abs(clip - peak) * clipped_distance;
  float3 inverse_position = float3(
      denom.x != 0.f ? (shoulder_range * remaining_distance.x) / denom.x : 0.f,
      denom.y != 0.f ? (shoulder_range * remaining_distance.y) / denom.y : 0.f,
      denom.z != 0.f ? (shoulder_range * remaining_distance.z) / denom.z : 0.f);
  float3 flat_weight = exp2(-inverse_position * rcp(strength));
  float3 transition = clipped_distance * flat_weight * rcp(clip_range * (flat_weight + inverse_position));
  return mad(peak - clip, transition, min(color, clip));
}

float3 larp_hdr_screenshot_join(float3 frame) {
  int tm = (int)round(larp_tone_map_type);
  float diffuse_white = clamp(larp_diffuse_white_nits, 40.f, 1000.f);
  float peak_nits = max(larp_peak_white_nits, diffuse_white);
  float3 color = frame / diffuse_white;
  float peak_ratio = peak_nits / diffuse_white;

  if (tm != 4 && peak_ratio > 1.f) {
    float mid_gray = pow(vanilla_plus::MID_Y / vanilla_plus::SDR_WHITE, 0.9811f);
    if (tm == 2) {
      float3x3 to_space = mul(photopic_drt::BT709_TO_M16_MAT, renodx::color::AP1_TO_BT709_MAT);
      float3 white = photopic_drt::WHITE_M16;
      color = mul(to_space, color) / white;
      color = larp_c_infinity_rolloff_clipped(color, 1.f, mid_gray, 1.5f, peak_ratio);
      color = mul(photopic_drt::M16_TO_BT709_MAT, color * white);
    } else if (tm == 3) {
      float3x3 to_space = mul(renodx::tonemap::psychov::PSYCHO37_BT709_TO_LMS, renodx::color::AP1_TO_BT709_MAT);
      float3 white = renodx::tonemap::psychov::PSYCHO37_WHITE_LMS;
      color = mul(to_space, color) / white;
      color = larp_c_infinity_rolloff_clipped(color, 1.f, mid_gray, 1.5f, peak_ratio);
      color = mul(renodx::tonemap::psychov::PSYCHO37_LMS_TO_BT709, color * white);
    } else {
      color = larp_c_infinity_rolloff_clipped(color, 1.f, mid_gray, 1.5f, peak_ratio);
      color = mul(renodx::color::AP1_TO_BT709_MAT, color);
    }
  } else {
    color = mul(renodx::color::AP1_TO_BT709_MAT, color);
  }

  return pow(saturate(color), 1.f / 2.2f);
}
