#ifndef LARP_HDR_CONFIG_HLSLI_
#define LARP_HDR_CONFIG_HLSLI_

// SPDX-License-Identifier: GPL-3.0-or-later
// Shared 36-dword root CBV layout filled per draw/dispatch by larp-gpu
// (`crates/larp-gpu/src/tonemap.rs`) at b13, space50.

cbuffer LarpHdrConfig : register(b13, space50) {
  // Row 0
  float larp_tone_map_type;         // 0: 0 Vanilla, 1 Vanilla+, 2 PhotopicDRT, 3 PsychoV-37, 4 SDR; 10/11 hdrshot
  float larp_peak_white_nits;       // 1: Display peak in nits
  float larp_diffuse_white_nits;    // 2: Scene diffuse white in nits (default 203)
  uint  larp_heap_view_slot;        // 3: Reserved for larp-shader heap view slot
  // Row 1
  float larp_exposure;              // 4: Pre-tonemap exposure multiplier (neutral 1)
  float larp_highlights;            // 5: Highlights (neutral 1)
  float larp_shadows;               // 6: Shadows (neutral 1)
  float larp_contrast;              // 7: Contrast (neutral 1)
  // Row 2
  float larp_saturation;            // 8: Saturation (neutral 1)
  float larp_blowout;               // 9: Highlight blowout (neutral 0)
  float larp_flare;                 // 10: Deep-black flare (neutral 0)
  float larp_color_grade_strength;  // 11: Pre-tonemap grade blend (neutral 1)
  // Row 3
  float larp_gamut_target;          // 12: 0 Auto (EDID), 1 DCI-P3, 2 BT.2020
  float larp_ui_white_nits;         // 13: UI/HUD diffuse white in nits (read by lower.rs row 3 .y)
  float larp_vignette;              // 14: Vignette strength (read by lower.rs row 3 .z)
  float larp_flags;                 // 15: > 0.5 active (read by lower.rs row 3 .w)
  // Row 4
  float larp_gamut_to_xyz_00;       // 16
  float larp_gamut_to_xyz_01;       // 17
  float larp_gamut_to_xyz_02;       // 18
  float larp_gamut_to_xyz_10;       // 19
  // Row 5
  float larp_gamut_to_xyz_11;       // 20
  float larp_gamut_to_xyz_12;       // 21
  float larp_gamut_to_xyz_20;       // 22
  float larp_gamut_to_xyz_21;       // 23
  // Row 6
  float larp_reserved_24;           // 24: Reserved (kept at 0.0 for CBV layout compatibility)
  float larp_vignette_override;     // 25: Vignette override flag (read by lower.rs row 6 .y)
  float larp_gamut_to_xyz_22;       // 26
  float larp_scotopic_shift;        // 27: Dark-area scotopic shift strength (neutral 1)
  // Row 7
  float larp_bloom;                 // 28: PostFX bloom strength (neutral 1)
  float larp_lens_flares;           // 29: PostFX lens flare strength (neutral 1)
  float larp_dynamic_gradient;      // 30: Dynamic screen gradient strength (neutral 1)
  float larp_le_shadow_contrast;    // 31: Local exposure shadow contrast strength (neutral 1)
  // Row 8
  float larp_le_highlight_contrast; // 32: Local exposure highlight contrast strength (neutral 1)
  float larp_le_detail_contrast;    // 33: Local exposure detail contrast strength (neutral 1)
  float larp_reserved_34;           // 34
  float larp_reserved_35;           // 35
};

#endif  // LARP_HDR_CONFIG_HLSLI_
