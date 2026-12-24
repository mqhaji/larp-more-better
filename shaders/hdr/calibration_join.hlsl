// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR calibration menu tone-map join for larp-more-better.

#include "tonemap_core.hlsli"

float3 larp_hdr_calibration_join(float3 scene, ByteAddressBuffer params_buf) {
  return larp_tonemap_for_output(renodx::color::Ap0FromBT709(scene), params_buf);
}
