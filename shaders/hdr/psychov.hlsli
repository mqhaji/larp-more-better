#ifndef LARP_HDR_PSYCHOV_HLSLI_
#define LARP_HDR_PSYCHOV_HLSLI_

/*
 * Copyright (C) 2026 Musa Haji
 * SPDX-License-Identifier: MIT
 */

#include "psychov/test37.hlsli"

// PsychoV-37 wrapper: Weighted Opponent log-cone response with folded Log
// 1-Step BT.2020 gamut compression. Takes the scene in BT.709 without the RRT
// and returns BT.709 relative to Diffuse White.
namespace psychov {
struct Config {
  float peak;
  float exposure;
  float highlights;
  float shadows;
  float contrast;
  float saturation;
  float cone_response_exponent;
  float anchor_in;
  float anchor_out;
};

Config CreateMatchedConfig(
    float peak,
    float anchor_in,
    float anchor_out,
    float target_y,
    float target_slope,
    float exposure,
    float highlights,
    float shadows,
    float contrast,
    float saturation) {
  Config config;
  config.anchor_in = anchor_in;
  config.anchor_out = anchor_out;
  config.peak = max(peak, anchor_out + 1e-6f);
  float h = max((renodx::tonemap::psychov::PSYCHO37_REFERENCE_SIMULTANEOUS_RANGE_LOG10 * 0.5f)
                    / log10(config.peak / anchor_out),
                1.f);
  float k = pow(anchor_out / config.peak, h);
  float u_h = pow(target_y / config.peak, h);
  float inv_slope = (1.f - u_h) / target_slope;
  float exposure_scale = pow(target_y / anchor_out, inv_slope)
                         * pow((1.f - k) / (1.f - u_h), inv_slope / h);
  config.exposure = exposure_scale * exposure;
  config.highlights = max(highlights, 1e-4f);
  config.shadows = max(shadows, 0.f);
  config.contrast = max(contrast, 1e-4f);
  config.saturation = 0.90f * max(saturation, 0.f);
  config.cone_response_exponent = target_slope * (1.f - k) / (1.f - u_h);
  return config;
}

float3 ApplyToneMap(float3 bt709, Config config) {
  return renodx::tonemap::psychov::psychotm_test37(
      bt709, config.peak, config.exposure,
      config.highlights, config.shadows,
      max(config.contrast, 1e-4f), config.saturation,
      config.cone_response_exponent,
      config.anchor_in.xxx, config.anchor_out.xxx,
      1.f, 1);  // fit to BT.2020; remaining params use stock Test37 defaults
}
}  // namespace psychov

#endif  // LARP_HDR_PSYCHOV_HLSLI_
