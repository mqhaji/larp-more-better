// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR tone-map 3D LUT builder join for larp-more-better.
// Replaces the per-texel body of the 64^3 TonemapOnly compute builders when
// a non-Vanilla tone mapper (Vanilla+, PhotopicDRT, PsychoV-37, SDR) is active,
// avoiding per-pixel tone mapping in PS_Composite.

#include "tonemap_core.hlsli"

float3 larp_hdr_lut_join(uint3 tid, bool gamut_compress, ByteAddressBuffer params_buf, ByteAddressBuffer lut_buf) {
  float coding_x = asfloat(lut_buf.Load(0));
  float3 coord = float3(tid) * coding_x;
  float3 scene = max(1e-12f, quasilog::Decode(coord));

  int tm = (int)round(larp_tone_map_type);
  float3 aces = renodx::color::Ap0FromBT709(scene);
  if (gamut_compress && tm != 2 && tm != 3) {
    float3 limits = asfloat(lut_buf.Load3(16));
    float3 thresholds = asfloat(lut_buf.Load3(28));
    float exponent = asfloat(lut_buf.Load(40));
    float3 ap1_gc = ApplyAcesGamutCompression(mul(renodx::color::AP0_TO_AP1_MAT, aces), limits, thresholds, exponent);
    aces = mul(renodx::color::AP1_TO_AP0_MAT, ap1_gc);
  }

  return larp_tonemap_for_output(aces, params_buf);
}
