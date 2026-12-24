#ifndef LARP_HDR_FOOTAGE_JOIN_HLSL_
#define LARP_HDR_FOOTAGE_JOIN_HLSL_

// SPDX-License-Identifier: GPL-3.0-or-later
// Clean-room HDR-safe footage blend modes in SDR-effects space (BT.709 gamma 2.4
// normalized to larp_diffuse_white_nits). Matches the 27 standard blend modes
// without Reinhard compression or paper-white scaling drift.

#include "sdr_effects.hlsli"

static const float LARP_FOOTAGE_TWO_PI = 6.2831854820251465f;
static const float LARP_FOOTAGE_PI = 3.1415927410125732f;
static const float LARP_FOOTAGE_HALF_PI = 1.5707963705062866f;
static const float LARP_FOOTAGE_INV_PI = 0.31830987334251404f;
static const float LARP_HCL_LUMA_NORM = 0.9425879120826721f;
static const float LARP_HCL_GAMMA_LOG2E = 0.04328085109591484f;

float larp_bt709_luma(float3 rgb) {
  return mad(0.0722f, rgb.b, mad(0.2126f, rgb.r, 0.7152f * rgb.g));
}

float3 larp_rgb_to_hcl(float3 rgb) {
  float min_c = min(rgb.r, min(rgb.g, rgb.b));
  float max_c = max(rgb.r, max(rgb.g, rgb.b));
  float chroma = max_c - min_c;
  float hue_pi = 0.f;
  float weight = LARP_HCL_GAMMA_LOG2E;

  if (chroma != 0.f) {
    float drg = rgb.r - rgb.g;
    float dgb = rgb.g - rgb.b;
    if (drg == 0.f) {
      hue_pi = dgb < 0.f ? -0.5f : 0.5f;
    } else {
      float ratio = dgb / drg;
      float ar = abs(ratio);
      float x = ar > 1.f ? (1.f / ar) : ar;
      float x2 = x * x;
      float poly = mad(mad(mad(mad(x2, 0.0208350997f, -0.0851330012f), x2, 0.180141002f), x2, -0.330299497f), x2, 0.999866009f);
      float angle = ar > 1.f ? mad(-x, poly, LARP_FOOTAGE_HALF_PI) : (x * poly);
      if (ratio < 0.f) angle = -angle;
      if (drg < 0.f) angle += (dgb >= 0.f ? LARP_FOOTAGE_PI : -LARP_FOOTAGE_PI);
      hue_pi = angle * LARP_FOOTAGE_INV_PI;
    }
    weight *= min_c / max(max_c, 1e-6f);
  }

  weight = exp2(weight);
  float hue = frac(mad(0.5f, hue_pi, -min(frac(hue_pi), frac(-hue_pi)) * (1.f / 6.f)));
  hue = hue >= 1.f ? 0.99999994f : hue;
  float luma = mad(weight, max_c + min_c, -min_c) * LARP_HCL_LUMA_NORM;
  return float3(hue, weight * chroma, luma);
}

float3 larp_hcl_to_rgb(float3 hcl) {
  if (hcl.z == 0.f) return 0.f;

  float hue = hcl.x;
  float chroma = hcl.y;
  float luma = hcl.z * (1.f / LARP_HCL_LUMA_NORM);
  float hue_off = hue + min(frac(2.f * hue) * 0.25f, frac(-2.f * hue) * 0.125f);
  float turns = hue_off - trunc(hue_off);
  turns -= round(turns);
  float angle = turns * LARP_FOOTAGE_TWO_PI;
  float s = abs(turns) == 0.5f ? 0.f : sin(angle);
  float c = abs(turns) == 0.25f ? 0.f : cos(angle);
  float weight = exp2(LARP_HCL_GAMMA_LOG2E * mad(-chroma, 1.f / max(luma, 1e-6f), 1.f));
  float denom_c = abs(c) < 1e-6f ? (c < 0.f ? -1e-6f : 1e-6f) : c;
  float t = s / denom_c;
  float safe_t = abs(t) < 1e-6f ? (t < 0.f ? -1e-6f : 1e-6f) : t;
  float sector = 6.f * hue;

  float3 rgb;
  if (sector <= 1.f) {
    rgb = float3(1.f, t / (1.f + t), 0.f);
  } else if (sector <= 2.f) {
    rgb = float3((1.f + t) * (1.f / safe_t), 1.f, 0.f);
  } else if (sector <= 3.f) {
    rgb = float3(0.f, 1.f, 1.f + t);
  } else if (sector <= 4.f) {
    rgb = float3(0.f, 1.f / (1.f + t), 1.f);
  } else if (sector <= 5.f) {
    rgb = float3(1.f / (-safe_t), 0.f, 1.f);
  } else {
    rgb = float3(1.f, 0.f, -t);
  }

  float min_base = (luma - chroma) * (1.f / max(mad(2.f, weight, -1.f), 1e-6f));
  return mad(rgb, chroma * (1.f / weight), min_base);
}

float3 larp_footage_blend(float3 fg, float3 bg, uint mode) {
  // Balanced binary decision tree to avoid LLVM `switch` instructions.
  if (mode < 14u) {
    if (mode < 7u) {
      if (mode < 4u) {
        if (mode < 2u) {
          return fg;  // 0 Normal, 1 Dissolve
        }
        if (mode == 2u) {
          return min(fg, bg);  // 2 Darken
        }
        return max(fg, 0.f) * bg;  // 3 Multiply
      }
      if (mode == 4u) {
        float3 bg_s = saturate(bg);
        float3 fg_s = saturate(fg);
        return saturate(1.f - (1.f - bg_s) * (1.f / max(fg_s, 1e-6f))) + (bg - bg_s);  // 4 ColorBurn
      }
      if (mode == 5u) {
        return max(min(bg, 0.f), bg + fg - 1.f);  // 5 LinearBurn
      }
      return larp_bt709_luma(fg) < larp_bt709_luma(bg) ? fg : bg;  // 6 DarkerColor
    }
    if (mode < 11u) {
      if (mode == 7u) {
        return max(fg, bg);  // 7 Lighten
      }
      if (mode == 8u) {
        float3 bg_s = saturate(bg);
        float3 fg_s = saturate(fg);
        return saturate(1.f - (1.f - bg_s) * (1.f - fg_s)) + (bg - bg_s);  // 8 Screen
      }
      if (mode == 9u) {
        float3 bg_s = saturate(bg);
        float3 fg_s = saturate(fg);
        return saturate(bg_s * (1.f / max(1.f - fg_s, 1e-6f))) + (bg - bg_s);  // 9 ColorDodge
      }
      return bg + max(fg, 0.f);  // 10 LinearDodge
    }
    if (mode == 11u) {
      return larp_bt709_luma(fg) > larp_bt709_luma(bg) ? fg : bg;  // 11 LighterColor
    }
    if (mode == 12u) {
      float3 bg_s = saturate(bg);
      float3 fg_s = saturate(fg);
      float3 dark = 2.f * fg_s * bg_s;
      float3 light = mad(-2.f * (1.f - fg_s), 1.f - bg_s, 1.f);
      return saturate(select(bg_s < 0.5f, dark, light)) + (bg - bg_s);  // 12 Overlay
    }
    // 13 SoftLight
    float3 bg_s = saturate(bg);
    float3 fg_s = saturate(fg);
    float3 dark = mad(bg_s, mad(-2.f, fg_s, 1.f), 2.f * fg_s) * bg_s;
    float3 light = mad(sqrt(bg_s), mad(2.f, fg_s, -1.f), (1.f - fg_s) * (2.f * bg_s));
    return saturate(select(fg_s < 0.5f, dark, light)) + (bg - bg_s);
  }
  if (mode < 21u) {
    if (mode < 17u) {
      if (mode == 14u) {
        float3 bg_s = saturate(bg);
        float3 fg_s = saturate(fg);
        float3 dark = 2.f * fg_s * bg_s;
        float3 light = mad(-2.f * (1.f - fg_s), 1.f - bg_s, 1.f);
        return saturate(select(fg_s < 0.5f, dark, light)) + (bg - bg_s);  // 14 HardLight
      }
      if (mode == 15u) {
        float3 bg_s = saturate(bg);
        float3 fg_s = saturate(fg);
        float3 burn = mad(-(1.f - bg_s), 1.f / max(fg_s + fg_s, 1e-6f), 1.f);
        float3 dodge = bg_s * (1.f / max(mad(-2.f, fg_s, 2.f), 1e-6f));
        return saturate(select(fg_s < 0.5f, burn, dodge)) + (bg - bg_s);  // 15 VividLight
      }
      return max(min(bg, 0.f), bg + mad(2.f, fg, -1.f));  // 16 LinearLight
    }
    if (mode == 17u) {
      return select(fg < 0.5f, min(fg + fg, bg), max(mad(2.f, fg, -1.f), bg));  // 17 PinLight
    }
    if (mode == 18u) {
      return select(bg + mad(2.f, fg, -1.f) < 0.5f, 0.f, 1.f);  // 18 HardMix
    }
    if (mode == 19u) {
      return abs(fg - bg);  // 19 Difference
    }
    float3 bg_s = saturate(bg);
    float3 fg_s = saturate(fg);
    return saturate(mad(-2.f * fg_s, bg_s, fg_s + bg_s)) + (bg - bg_s);  // 20 Exclusion
  }
  if (mode < 23u) {
    if (mode == 21u) {
      return max(min(bg, 0.f), bg - fg);  // 21 Subtract
    }
    float3 bg_s = saturate(bg);
    float3 fg_s = saturate(fg);
    return saturate(select(fg_s > 0.f, bg_s * (1.f / max(fg_s, 1e-6f)), 0.f)) + (bg - bg_s);  // 22 Divide
  }
  // 23 Hue, 24 Saturation, 25 Color, 26 Luminosity
  float3 bg_s = saturate(bg);
  float3 fg_s = saturate(fg);
  float3 hcl_fg = larp_rgb_to_hcl(fg_s);
  float3 hcl_bg = larp_rgb_to_hcl(bg_s);
  float3 target;
  if (mode < 25u) {
    target = mode == 23u ? float3(hcl_fg.x, hcl_bg.y, hcl_bg.z) : float3(hcl_bg.x, hcl_fg.y, hcl_bg.z);
  } else {
    target = mode == 25u ? float3(hcl_fg.x, hcl_fg.y, hcl_bg.z) : float3(hcl_bg.x, hcl_bg.y, hcl_fg.z);
  }
  return saturate(larp_hcl_to_rgb(target)) + (bg - bg_s);
}

float3 larp_footage_join(float3 fg, float3 bg_ap1_nits, float blend_alpha, uint mode) {
  float3 bg = larp_encode_for_sdr_effects(bg_ap1_nits);
  float3 blended = larp_footage_blend(fg, bg, mode);
  float3 mixed = mad(blended - bg, blend_alpha, bg);
  return larp_decode_from_sdr_effects(mixed);
}

#endif  // LARP_HDR_FOOTAGE_JOIN_HLSL_
