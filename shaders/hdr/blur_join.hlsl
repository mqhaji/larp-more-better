// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR-to-SDR UI blur copy join for larp-more-better.
// Tone-mapped HDR frames already encode display nits with diffuse white at
// larp_diffuse_white_nits, so normalize by diffuse white, adapt D60 -> D65
// into BT.709, clip to [0, 1], and encode with the pass gamma.

#include "color_spaces.hlsli"
#include "config.hlsli"

float3 larp_hdr_blur_join(float3 ap1, float gamma) {
  float diffuse_white = clamp(larp_diffuse_white_nits, 40.f, 1000.f);
  float3 bt709 = saturate(mul(renodx::color::AP1_TO_BT709_MAT, ap1) / diffuse_white);
  return pow(bt709, rcp(max(gamma, 1e-6f)));
}
