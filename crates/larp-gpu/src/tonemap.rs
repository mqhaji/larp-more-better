//! Native HDR tone mapping and grading before the interface (GPL-3.0-or-later).
//! Runtime shader joins and custom overrides read 36 dwords at `b13 space50`
//! ([`LAYER_CONSTANTS_REGISTER`]) through a root CBV added by `crate::pipeline::host`
//! and filled per draw by `crate::draw`.
//!
//! The settings: `LARP_HDR_TONEMAP` (`photopic_drt` default, `vanilla`,
//! `vanilla_plus`, `psychov`, `sdr`), `LARP_HDR_PEAK_AUTO` (`1` default: use
//! the display's EDID peak), `LARP_HDR_PEAK_NITS` (manual peak when auto is
//! off, `48..=10000`), `LARP_HDR_GAMUT_TARGET` (`auto` EDID default, `dci_p3`,
//! `bt2020`), grading (`LARP_HDR_EXPOSURE`, `_HIGHLIGHTS`, `_SHADOWS`,
//! `_CONTRAST`, `_SATURATION`, `_BLOWOUT`, `_FLARE`, `_GRADE_STRENGTH`,
//! `_SCOTOPIC_SHIFT`, `_LOCAL_EXPOSURE_*`, `_BLOOM`, `_LENS_FLARES`,
//! `_DYNAMIC_GRADIENT`, `_VIGNETTE`), diffuse white `LARP_HDR_GAME_NITS` (203),
//! and UI brightness `LARP_HDR_UI_NITS` (203). They change at any time
//! ([`set`], the F10 menu); the shaders read them at their next draw. Only
//! where the game draws in HDR do they do anything: the shaders test its HDR
//! flag. `LARP_VIGNETTE=0` starts the screen vignette at zero in both output
//! modes. The F10 vignette field can change it in HDR.

use std::sync::atomic::{AtomicU32, Ordering::Relaxed};

/// The register and space of the layer's constants in a replacement.
pub(crate) const LAYER_CONSTANTS_REGISTER: u32 = 13;
pub(crate) const LAYER_CONSTANTS_SPACE: u32 = 50;
/// Their size in dwords.
pub(crate) const LAYER_CONSTANTS_DWORDS: u32 = 36;

/// The dwords, as the shaders' `LarpHdrConfig` lays them out.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(usize)]
pub enum Field {
    /// 0 Vanilla (game), 1 Vanilla+, 2 PhotopicDRT, 3 PsychoV-37, 4 SDR.
    ToneMapper = 0,
    PeakNits = 1,
    /// Scene diffuse white in nits (default 203.0).
    GameNits = 2,
    /// View heap slot for bit-31 descriptor list words (read-only).
    HeapViewSlot = 3,
    Exposure = 4,
    Highlights = 5,
    Shadows = 6,
    Contrast = 7,
    Saturation = 8,
    Blowout = 9,
    Flare = 10,
    GradeStrength = 11,
    /// 0 Auto (EDID), 1 DCI-P3, 2 BT.2020.
    GamutTarget = 12,
    /// Game UI/HUD diffuse white in nits (`LARP_HDR_UI_NITS`, default 203.0).
    UiNits = 13,
    Vignette = 14,
    /// Above 0.5: active.
    Flags = 15,
    /// CPU-computed D65-balanced target gamut -> XYZ 3x3 matrix (populated in `constants()`).
    GamutToXyz00 = 16,
    GamutToXyz01 = 17,
    GamutToXyz02 = 18,
    GamutToXyz10 = 19,
    GamutToXyz11 = 20,
    GamutToXyz12 = 21,
    GamutToXyz20 = 22,
    GamutToXyz21 = 23,
    /// Reserved slot (kept at 0.0 for CBV layout compatibility).
    Reserved24 = 24,
    VignetteOverride = 25,
    GamutToXyz22 = 26,
    /// Dark-area scotopic blue shift strength (`LARP_HDR_SCOTOPIC_SHIFT`, default 1.0).
    ScotopicShift = 27,
    /// PostFX bloom strength (`LARP_HDR_BLOOM`, default 1.0).
    Bloom = 28,
    /// PostFX lens flare strength (`LARP_HDR_LENS_FLARES`, default 1.0).
    LensFlares = 29,
    /// Dynamic screen gradient strength (`LARP_HDR_DYNAMIC_GRADIENT`, default 1.0).
    DynamicGradient = 30,
    /// Local exposure shadow contrast strength (`LARP_HDR_LOCAL_EXPOSURE_SHADOW`, default 1.0).
    LocalExposureShadowContrast = 31,
    /// Local exposure highlight contrast strength (`LARP_HDR_LOCAL_EXPOSURE_HIGHLIGHT`, default 1.0).
    LocalExposureHighlightContrast = 32,
    /// Local exposure detail contrast strength (`LARP_HDR_LOCAL_EXPOSURE_DETAIL`, default 1.0).
    LocalExposureDetailContrast = 33,
}

/// The heap view's slot the translation names for a list word with bit 31
/// set (the joined HDR composite site, "Bounds").
const HEAP_VIEW_SLOT: u32 = 606_783;

static VALUES: [AtomicU32; LAYER_CONSTANTS_DWORDS as usize] = [const { AtomicU32::new(0) }; LAYER_CONSTANTS_DWORDS as usize];
/// The values the start gave (the variables'), for a setting put back to its default.
static DEFAULTS: [AtomicU32; LAYER_CONSTANTS_DWORDS as usize] = [const { AtomicU32::new(0) }; LAYER_CONSTANTS_DWORDS as usize];
static PEAK_GIVEN_AT_START: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
/// The peak was given manually (auto peak brightness is off).
static PEAK_GIVEN: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
/// Master screen vignette toggle (`Graphics -> Screen vignette` / `LARP_VIGNETTE=0`).
/// Kept separate from `Field::Vignette` so the RenoDX Vignette slider value survives Off/On flips.
static VIGNETTE_MASTER_OFF: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static STARTED: std::sync::Once = std::sync::Once::new();

fn env_f32(name: &str) -> Option<f32> {
    std::env::var(name).ok().and_then(|v| v.trim().parse::<f32>().ok()).filter(|v| v.is_finite())
}

/// The tone mapper's number for a name (`vanilla`, `vanilla_plus`,
/// `photopic_drt`, `psychov`, `sdr`); legacy `game`/`off` map to `vanilla`.
pub fn tone_mapper_of(name: &str) -> Option<f32> {
    match name.trim().to_ascii_lowercase().as_str() {
        "vanilla" | "native" | "game" | "off" => Some(0.0),
        "vanilla_plus" | "vanilla+" | "vanillaplus" => Some(1.0),
        "photopic_drt" | "photopicdrt" | "photopic" | "default" | "" => Some(2.0),
        "psychov" | "psychov-37" | "psychov37" => Some(3.0),
        "sdr" => Some(4.0),
        _ => None,
    }
}

/// Target color gamut index for a name (`auto`/`edid`, `dci_p3`, `bt2020`).
pub fn gamut_target_of(name: &str) -> Option<f32> {
    match name.trim().to_ascii_lowercase().as_str() {
        "auto" | "edid" | "default" | "0" | "" => Some(0.0),
        "dci_p3" | "dci-p3" | "p3" | "1" => Some(1.0),
        "bt2020" | "bt.2020" | "rec2020" | "2" => Some(2.0),
        _ => None,
    }
}

fn put(field: Field, value: f32) {
    VALUES[field as usize].store(value.to_bits(), Relaxed);
}

fn get(field: Field) -> f32 {
    f32::from_bits(VALUES[field as usize].load(Relaxed))
}

/// Read the initial settings from the environment.
fn start() {
    STARTED.call_once(|| {
        let mapper = std::env::var("LARP_HDR_TONEMAP").unwrap_or_default();
        put(Field::ToneMapper, tone_mapper_of(&mapper).unwrap_or(2.0));
        let peak = env_f32("LARP_HDR_PEAK_NITS").filter(|&n| n > 0.0);
        let peak_auto_env = std::env::var("LARP_HDR_PEAK_AUTO").ok();
        let manual_peak = match peak_auto_env.as_deref().map(|v| v.trim().to_ascii_lowercase()) {
            Some(ref s) if matches!(s.as_str(), "1" | "on" | "true" | "yes") => false,
            Some(ref s) if matches!(s.as_str(), "0" | "off" | "false" | "no") => true,
            _ => peak.is_some(),
        };
        PEAK_GIVEN.store(manual_peak, Relaxed);
        let edid_fallback = crate::hdr::edid_peak_nits().unwrap_or(1000.0);
        put(Field::PeakNits, peak.unwrap_or(edid_fallback).clamp(48.0, 10000.0));
        put(Field::GameNits, env_f32("LARP_HDR_GAME_NITS").unwrap_or(203.0).clamp(48.0, 500.0));
        put(Field::UiNits, env_f32("LARP_HDR_UI_NITS").unwrap_or(203.0).clamp(48.0, 500.0));
        VALUES[Field::HeapViewSlot as usize].store(HEAP_VIEW_SLOT, Relaxed);
        for (field, name, default, lo, hi) in [
            (Field::Exposure, "LARP_HDR_EXPOSURE", 1.0, 0.0, 2.0),
            (Field::Highlights, "LARP_HDR_HIGHLIGHTS", 1.0, 0.0, 2.0),
            (Field::Shadows, "LARP_HDR_SHADOWS", 1.0, 0.0, 2.0),
            (Field::Contrast, "LARP_HDR_CONTRAST", 1.0, 0.0, 2.0),
            (Field::Saturation, "LARP_HDR_SATURATION", 1.0, 0.0, 2.0),
            (Field::Blowout, "LARP_HDR_BLOWOUT", 0.0, 0.0, 1.0),
            (Field::Flare, "LARP_HDR_FLARE", 0.0, 0.0, 1.0),
            (Field::GradeStrength, "LARP_HDR_GRADE_STRENGTH", 1.0, 0.0, 1.0),
            (Field::ScotopicShift, "LARP_HDR_SCOTOPIC_SHIFT", 1.0, 0.0, 1.0),
            (Field::Bloom, "LARP_HDR_BLOOM", 1.0, 0.0, 1.0),
            (Field::LensFlares, "LARP_HDR_LENS_FLARES", 1.0, 0.0, 1.0),
            (Field::DynamicGradient, "LARP_HDR_DYNAMIC_GRADIENT", 1.0, 0.0, 1.0),
            (Field::LocalExposureShadowContrast, "LARP_HDR_LOCAL_EXPOSURE_SHADOW", 1.0, 0.0, 1.0),
            (Field::LocalExposureHighlightContrast, "LARP_HDR_LOCAL_EXPOSURE_HIGHLIGHT", 1.0, 0.0, 1.0),
            (Field::LocalExposureDetailContrast, "LARP_HDR_LOCAL_EXPOSURE_DETAIL", 1.0, 0.0, 1.0),
        ] {
            put(field, env_f32(name).unwrap_or(default).clamp(lo, hi));
        }
        let gamut = std::env::var("LARP_HDR_GAMUT_TARGET").unwrap_or_default();
        let gamut_val = gamut_target_of(&gamut).unwrap_or(0.0);
        put(Field::GamutTarget, gamut_val);
        crate::hdr::set_gamut_target(gamut_val.round() as u32);
        let vig_off = vignette_off();
        VIGNETTE_MASTER_OFF.store(vig_off, Relaxed);
        let raw_vig = initial_vignette(false, env_f32("LARP_HDR_VIGNETTE")).clamp(0.0, 1.0);
        put(Field::Vignette, raw_vig);
        put(Field::VignetteOverride, f32::from(vig_off || (raw_vig - 1.0).abs() > 0.001));
        put(Field::Reserved24, 0.0);
        put(Field::Flags, if wanted() { 1.0 } else { 0.0 });
        if manual_peak {
            crate::hdr::set_peak_nits(Some(get(Field::PeakNits)));
        } else {
            crate::hdr::set_peak_nits(Some(0.0));
        }
        for (d, v) in DEFAULTS.iter().zip(&VALUES) {
            d.store(v.load(Relaxed), Relaxed);
        }
        PEAK_GIVEN_AT_START.store(manual_peak, Relaxed);
        tracing::info!(
            on = wanted(),
            tone_mapper = get(Field::ToneMapper),
            gamut_target = get(Field::GamutTarget),
            peak_nits = if manual_peak { format!("{}", get(Field::PeakNits)) } else { "auto (EDID)".to_owned() },
            "HDR tone mapping before the interface: settings"
        );
    });
}

pub(crate) fn wanted() -> bool {
    crate::hdr::tonemap_enabled()
}

fn initial_vignette(off: bool, hdr_strength: Option<f32>) -> f32 {
    if off { 0.0 } else { hdr_strength.unwrap_or(1.0).clamp(0.0, 2.0) }
}

/// Whether screen vignette starts disabled.
pub fn vignette_off() -> bool {
    crate::hdr::vignette_off()
}

pub fn vignette_switchable_at_runtime() -> bool {
    crate::hdr::vignette_switchable_at_runtime()
}

/// Current runtime screen vignette strength (0.0 = removed, 1.0 = vanilla).
pub fn vignette_strength() -> f32 {
    start();
    if VIGNETTE_MASTER_OFF.load(Relaxed) { 0.0 } else { get(Field::Vignette) }
}

/// Enables or disables the screen vignette at runtime (SDR and HDR, even with tone mapping off).
pub fn set_vignette_off(off: bool) {
    set_vignette_enabled(!off, 1.0);
}

/// Enables or disables the screen vignette at runtime, restoring `strength` (`0.0..=1.0`)
/// when re-enabled so RenoDX's Vignette slider is preserved across Graphics toggles.
pub fn set_vignette_enabled(on: bool, strength: f32) {
    start();
    VIGNETTE_MASTER_OFF.store(!on, Relaxed);
    if on {
        let clamped = if strength.is_finite() { strength.clamp(0.0, 1.0) } else { 1.0 };
        put(Field::Vignette, clamped);
        put(Field::VignetteOverride, f32::from((clamped - 1.0).abs() > 0.001));
    } else {
        put(Field::VignetteOverride, 1.0);
    }
}

/// Range of the 212-byte PostFX vignette/gradient constant-buffer block to neutralize.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum VignetteCbPatch {
    None,
    /// Zero only the 64-byte radial vignette falloff (`_1336`), leaving vertical &
    /// horizontal dynamic screen gradients intact.
    RadialOnly,
    /// Zero the full 212-byte radial falloff + vertical/horizontal screen-edge gradient block.
    RadialAndGradient,
}

fn vignette_cb_patch_for(hdr: bool, vig_strength: f32, dyn_grad: f32) -> VignetteCbPatch {
    let vig_off = vig_strength <= 0.001;
    if !hdr {
        return if vig_off { VignetteCbPatch::RadialAndGradient } else { VignetteCbPatch::None };
    }
    if !vig_off {
        return VignetteCbPatch::None;
    }
    if dyn_grad <= 0.001 {
        VignetteCbPatch::RadialAndGradient
    } else {
        VignetteCbPatch::RadialOnly
    }
}

/// Determines how much of the PostFX vignette/gradient CB block should be neutralized right now.
pub(crate) fn vignette_cb_patch_mode() -> VignetteCbPatch {
    start();
    vignette_cb_patch_for(
        crate::hdr::hdr_presenting_or_pending(),
        vignette_strength(),
        get(Field::DynamicGradient),
    )
}

/// Constant-buffer slot and byte offset of the 212-byte radial-falloff + screen-edge
/// gradient block neutralized at draw/dispatch time when Vignette (Dark Edges) is off.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct VignetteCbTarget {
    pub(crate) table_slot: u8,
    pub(crate) entry_idx: u32,
    pub(crate) patch_start: usize,
}

/// Whether the runtime screen vignette ("Dark Edges") setting is currently off (`<= 0.001`).
#[inline]
pub(crate) fn vignette_off_now() -> bool {
    vignette_strength() <= 0.001
}

/// Whether `shader_hash` is one of the 12 `PS_Composite*_97148495` variants and
/// the runtime screen vignette setting is currently off (`<= 0.001`).
#[inline]
#[allow(dead_code)]
pub(crate) fn composite_vignette_off(shader_hash: &str) -> bool {
    vignette_off_now() && COMPOSITE_VARIANTS.contains(&shader_hash)
}

/// Returns the constant-buffer override target for every shader that evaluates the
/// PostFX screen-edge gradient & radial falloff block (all 12 `PS_Composite*_97148495`
/// variants, the 4 alternate/late composite variants, and
/// `CS_ComputeLuminanceBilateralGrid_fd055897` which builds the local-exposure grid).
///
/// Neutralizing both the local-exposure bilateral grid and the PostFX composite keeps
/// grid luminance lookups synchronized so disabling Vignette never produces tile-sized
/// sky/cloud/water/silhouette blocks (`#260`–`#280`), with zero shader recompilation.
pub(crate) fn vignette_cb_target(shader_hash: &str) -> Option<VignetteCbTarget> {
    if COMPOSITE_VARIANTS.contains(&shader_hash) {
        Some(VignetteCbTarget {
            table_slot: 1,
            entry_idx: 0x540 / 32,
            patch_start: 592,
        })
    } else if shader_hash == BILATERAL_GRID_SHADER {
        Some(VignetteCbTarget {
            table_slot: 1,
            entry_idx: 0x80 / 32,
            patch_start: 16,
        })
    } else if LATE_COMPOSITE_ENTRY9.contains(&shader_hash) {
        Some(VignetteCbTarget {
            table_slot: 1,
            entry_idx: 0x120 / 32,
            patch_start: 592,
        })
    } else if LATE_COMPOSITE_ENTRY10.contains(&shader_hash) {
        Some(VignetteCbTarget {
            table_slot: 1,
            entry_idx: 0x140 / 32,
            patch_start: 592,
        })
    } else {
        None
    }
}

/// Local-exposure luminance bilateral grid compute shader
/// (`BilateralGrid:CS_ComputeLuminanceBilateralGrid_fd055897`), whose CB at Table 1 + 0x80
/// (entry 4) stores the identical 212-byte radial-falloff + screen-edge gradient block at
/// `[16..228)` (`0x10..0xE4`, offset `-576` from `PS_Composite` CB4 `[592..804)`).
pub(crate) const BILATERAL_GRID_SHADER: &str = "fd46520032208bed";

/// Alternate/late PostFX composite variants sharing the exact `CB4[592..804)` layout at
/// Table 1 + 0x120 (entry 9) and Table 1 + 0x140 (entry 10).
pub(crate) const LATE_COMPOSITE_ENTRY9: &[&str] = &[
    "82d44f765c54eb89",
    "2ec90dde3a54bd61",
];
pub(crate) const LATE_COMPOSITE_ENTRY10: &[&str] = &[
    "1965252b040ab7a1",
    "6866a329e6c04b06",
];

/// Composite variants with both vignette masks. The HDR output helpers are separate.
pub(crate) const COMPOSITE_VARIANTS: &[&str] = &[
    "04162eaed327d750",
    "0d516ef9c316e80e",
    "21da915f3071c7a5",
    "31d25b75128c30a0",
    "5970ee6dbc47ec61",
    "6318f669e4f17d65",
    "7a5b7c591df68abf",
    "7c649c422f6208e4",
    "7e423c68e6346a24",
    "be9c4e3519c1360a",
    "bfd618d6a92d6fbd",
    "edc1d860ca8cdb6f",
];

/// The constants for a draw of a shader that binds them.
pub(crate) fn constants() -> [u32; LAYER_CONSTANTS_DWORDS as usize] {
    start();
    static FIRST: std::sync::Once = std::sync::Once::new();
    FIRST.call_once(|| tracing::info!("HDR tone mapping: a shader draws with the layer's constants (b13 space50)"));
    let mut values = VALUES.each_ref().map(|v| v.load(Relaxed));
    values[Field::HeapViewSlot as usize] = larp_shader::emit::heap_view_slot();
    let gamut_to_xyz = match f32::from_bits(values[Field::GamutTarget as usize]).round() as i32 {
        1 => crate::hdr::GAMUT_DCI_P3,
        2 => crate::hdr::GAMUT_BT2020,
        _ => crate::hdr::edid_gamut_to_xyz(),
    };
    values[Field::GamutToXyz00 as usize] = gamut_to_xyz[0].to_bits();
    values[Field::GamutToXyz01 as usize] = gamut_to_xyz[1].to_bits();
    values[Field::GamutToXyz02 as usize] = gamut_to_xyz[2].to_bits();
    values[Field::GamutToXyz10 as usize] = gamut_to_xyz[3].to_bits();
    values[Field::GamutToXyz11 as usize] = gamut_to_xyz[4].to_bits();
    values[Field::GamutToXyz12 as usize] = gamut_to_xyz[5].to_bits();
    values[Field::GamutToXyz20 as usize] = gamut_to_xyz[6].to_bits();
    values[Field::GamutToXyz21 as usize] = gamut_to_xyz[7].to_bits();
    values[Field::GamutToXyz22 as usize] = gamut_to_xyz[8].to_bits();
    // Use the display's EDID peak while auto peak brightness is active.
    if !PEAK_GIVEN.load(Relaxed)
        && let Some([_, max, _]) = crate::hdr::display_info()
    {
        values[Field::PeakNits as usize] = max.clamp(48.0, 10000.0).to_bits();
    }
    // An HDR screenshot (`crate::hdrshot`): the scene drawn instead of the picture, for its frames.
    if let Some(t) = crate::hdrshot::tone_mapper() {
        values[Field::ToneMapper as usize] = t.to_bits();
        values[Field::Flags as usize] = 1.0f32.to_bits();
    }
    // Ensure master-off or non-vanilla vignette strengths (including 0.0) apply even when HDR
    // tone mapping is toggled off (Flags == 0.0) or in vignette-only SDR mode.
    if VIGNETTE_MASTER_OFF.load(Relaxed) {
        values[Field::Vignette as usize] = 0.0f32.to_bits();
        values[Field::VignetteOverride as usize] = 1.0f32.to_bits();
    } else if (f32::from_bits(values[Field::Vignette as usize]) - 1.0).abs() > 0.001 {
        values[Field::VignetteOverride as usize] = 1.0f32.to_bits();
    }
    if !crate::hdr::hdr_presenting_or_pending() {
        values[Field::Flags as usize] = 0;
    }
    values
}

/// Whether automatic EDID peak brightness is enabled.
pub fn peak_auto() -> bool {
    start();
    !PEAK_GIVEN.load(Relaxed)
}

/// Switches between automatic EDID peak brightness (`true`) and the manual slider (`false`).
pub fn set_peak_auto(auto: bool) {
    start();
    PEAK_GIVEN.store(!auto, Relaxed);
    if auto {
        crate::hdr::set_peak_nits(Some(0.0));
    } else {
        let peak = get(Field::PeakNits).clamp(48.0, 10000.0);
        put(Field::PeakNits, peak);
        crate::hdr::set_peak_nits(Some(peak));
    }
}

fn clamp_field(field: Field, value: f32) -> f32 {
    match field {
        Field::ToneMapper => value.clamp(0.0, 4.0),
        Field::PeakNits => value.clamp(48.0, 10000.0),
        Field::GameNits | Field::UiNits => value.clamp(48.0, 500.0),
        Field::Exposure
        | Field::Highlights
        | Field::Shadows
        | Field::Contrast
        | Field::Saturation => value.clamp(0.0, 2.0),
        Field::Blowout
        | Field::Flare
        | Field::GradeStrength
        | Field::Vignette
        | Field::ScotopicShift
        | Field::Bloom
        | Field::LensFlares
        | Field::DynamicGradient
        | Field::LocalExposureShadowContrast
        | Field::LocalExposureHighlightContrast
        | Field::LocalExposureDetailContrast => value.clamp(0.0, 1.0),
        Field::GamutTarget => value.clamp(0.0, 2.0),
        _ => value,
    }
}

fn clamp_field_index(index: usize, value: f32) -> f32 {
    match index {
        0 => value.clamp(0.0, 4.0),
        1 => value.clamp(48.0, 10000.0),
        2 | 13 => value.clamp(48.0, 500.0),
        4..=8 => value.clamp(0.0, 2.0),
        9..=11 | 14 | 27..=33 => value.clamp(0.0, 1.0),
        12 => value.clamp(0.0, 2.0),
        _ => value,
    }
}

/// Changes one setting (the F10 menu); taken at the next draw.
pub fn set(field: Field, value: f32) {
    if !value.is_finite() {
        return;
    }
    start();
    let clamped = clamp_field(field, value);
    match field {
        Field::HeapViewSlot
        | Field::Reserved24
        | Field::GamutToXyz00
        | Field::GamutToXyz01
        | Field::GamutToXyz02
        | Field::GamutToXyz10
        | Field::GamutToXyz11
        | Field::GamutToXyz12
        | Field::GamutToXyz20
        | Field::GamutToXyz21
        | Field::GamutToXyz22
        | Field::VignetteOverride => {}
        Field::PeakNits => {
            put(field, clamped);
            if PEAK_GIVEN.load(Relaxed) {
                crate::hdr::set_peak_nits(Some(clamped));
            }
        }
        Field::GamutTarget => {
            put(Field::GamutTarget, clamped);
            crate::hdr::set_gamut_target(clamped.round() as u32);
        }
        Field::Vignette => {
            put(Field::Vignette, clamped);
            put(Field::VignetteOverride, f32::from((clamped - 1.0).abs() > 0.001 || VIGNETTE_MASTER_OFF.load(Relaxed)));
        }
        _ => put(field, clamped),
    }
}

/// The F10 menu's setting `field` ([`Field`]'s number): `value`, or the
/// start's where `None`.
pub fn ask(field: u8, value: Option<f64>) {
    start();
    let i = usize::from(field);
    if i > Field::LocalExposureDetailContrast as usize
        || i == Field::HeapViewSlot as usize
        || i == Field::Reserved24 as usize
        || i == Field::VignetteOverride as usize
        || (Field::GamutToXyz00 as usize..=Field::GamutToXyz21 as usize).contains(&i)
        || i == Field::GamutToXyz22 as usize
    {
        return;
    }
    let Some(v) = value.map(|v| v as f32).filter(|v| v.is_finite()) else {
        VALUES[i].store(DEFAULTS[i].load(Relaxed), Relaxed);
        if i == Field::ToneMapper as usize {
            VALUES[Field::Flags as usize].store(DEFAULTS[Field::Flags as usize].load(Relaxed), Relaxed);
        }
        if i == Field::PeakNits as usize {
            let at_start = PEAK_GIVEN_AT_START.load(Relaxed);
            PEAK_GIVEN.store(at_start, Relaxed);
            let default_peak = at_start.then(|| f32::from_bits(DEFAULTS[Field::PeakNits as usize].load(Relaxed)));
            crate::hdr::set_peak_nits(default_peak);
        }
        if i == Field::Vignette as usize {
            let def_vig = f32::from_bits(DEFAULTS[Field::Vignette as usize].load(Relaxed));
            put(Field::VignetteOverride, f32::from((def_vig - 1.0).abs() > 0.001 || VIGNETTE_MASTER_OFF.load(Relaxed)));
        }
        if i == Field::GamutTarget as usize {
            let def_gamut = f32::from_bits(DEFAULTS[Field::GamutTarget as usize].load(Relaxed));
            crate::hdr::set_gamut_target(def_gamut.round() as u32);
        }
        return;
    };
    if i == Field::ToneMapper as usize {
        put(Field::Flags, if v < 0.0 { 0.0 } else { 1.0 });
        put(Field::ToneMapper, v.clamp(0.0, 4.0));
        return;
    }
    if i == Field::PeakNits as usize {
        let clamped = v.clamp(48.0, 10000.0);
        put(Field::PeakNits, clamped);
        if PEAK_GIVEN.load(Relaxed) {
            crate::hdr::set_peak_nits(Some(clamped));
        }
        return;
    }
    if i == Field::GamutTarget as usize {
        let clamped = v.clamp(0.0, 2.0);
        put(Field::GamutTarget, clamped);
        crate::hdr::set_gamut_target(clamped.round() as u32);
        return;
    }
    if i == Field::Vignette as usize {
        let clamped = clamp_field(Field::Vignette, v);
        put(Field::Vignette, clamped);
        put(Field::VignetteOverride, f32::from((clamped - 1.0).abs() > 0.001 || VIGNETTE_MASTER_OFF.load(Relaxed)));
        return;
    }
    VALUES[i].store(clamp_field_index(i, v).to_bits(), Relaxed);
}

/// For the F10 menu: whether the tone mapping runs in this run, and with what.
pub fn status() -> String {
    if !wanted() {
        return "Not in this run: it needs HDR on at the start.".to_owned();
    }
    let draws = DRAWS.load(Relaxed);
    let values = constants();
    let peak = f32::from_bits(values[Field::PeakNits as usize]);
    let mapper = ["Vanilla", "Vanilla+", "PhotopicDRT", "PsychoV-37", "SDR"]
        .get(get(Field::ToneMapper).round() as usize)
        .copied()
        .unwrap_or("?");
    if get(Field::Flags) < 0.5 {
        return "Off: the game's own picture.".to_owned();
    }
    if draws == 0 {
        return format!("{mapper} to {peak:.0} nits, waiting for the game's HDR picture.");
    }
    format!("{mapper} to {peak:.0} nits, diffuse white {:.0}.", f32::from_bits(values[Field::GameNits as usize]))
}

/// The peak the tone mapper takes highlights to now, in nits (the display's where none is set).
pub fn peak_in_use() -> f32 {
    start();
    f32::from_bits(constants()[Field::PeakNits as usize])
}

/// Explicit user-configured peak brightness in nits when set by `lmb.toml`, `settings.ini`,
/// F10, or `LARP_HDR_PEAK_NITS`; `None` when following the display.
pub fn explicit_peak_nits() -> Option<f32> {
    start();
    PEAK_GIVEN.load(Relaxed).then(|| get(Field::PeakNits))
}

/// One setting as it stands (the F10 menu); the peak 0 while it is the display's.
pub fn value(field: Field) -> f32 {
    start();
    if field == Field::PeakNits && !PEAK_GIVEN.load(Relaxed) {
        return 0.0;
    }
    get(field)
}

/// FNV-1a, 64 bits, for shader-container diagnostics.
fn fnv1a64(bytes: &[u8]) -> u64 {
    bytes.iter().fold(0xcbf2_9ce4_8422_2325u64, |h, &b| (h ^ u64::from(b)).wrapping_mul(0x0000_0100_0000_01b3))
}

/// A container's part `fourcc`, with its 8 header bytes.
fn part_with_header<'a>(bytes: &'a [u8], fourcc: &[u8; 4]) -> Option<&'a [u8]> {
    let word = |at: usize| bytes.get(at..at + 4).map(|b| u32::from_le_bytes(b.try_into().unwrap()) as usize);
    if bytes.get(..4)? != b"DXBC" {
        return None;
    }
    let count = word(28)?;
    (0..count.min(64)).find_map(|i| {
        let at = word(32 + i * 4)?;
        let len = word(at + 4)?;
        (bytes.get(at..at + 4)? == fourcc).then(|| bytes.get(at..at + 8 + len)).flatten()
    })
}

/// Log a translated pixel program whose signatures match the composite or output pass.
pub(crate) fn note_translation(hash: &str, dxil: &[u8]) {
    const COMPOSITE: (u64, u64) = (0x4D23_6D99_DDA0_1890, 0xF6A2_D634_682B_DFF1);
    const PQ_OUTPUT: (u64, u64) = (0x1C44_8B4A_D7ED_C44B, 0xF6A2_D634_682B_DFF1);
    let (Some(i), Some(o)) = (part_with_header(dxil, b"ISG1"), part_with_header(dxil, b"OSG1")) else {
        return;
    };
    let sig = (fnv1a64(i), fnv1a64(o));
    let what = if sig == COMPOSITE {
        "the final composite"
    } else if sig == PQ_OUTPUT {
        "the PQ output"
    } else {
        return;
    };
    tracing::info!(
        hash,
        size = dxil.len(),
        fnv1a64 = format_args!("{:016x}", fnv1a64(dxil)),
        "HDR tone mapping: pixel program {hash} is {what}"
    );
}

/// Number of GPU draws/dispatches that bound the RenoDX layer constants (`b13 space50`).
pub fn draws() -> u64 {
    DRAWS.load(Relaxed)
}

/// Logs a one-time warning if HDR10 has been presenting for 300+ frames without
/// any RenoDX shader hook firing (e.g. after a broken upstream rebase or bad cache).
pub(crate) fn check_hook_health(frame: u64) {
    static WARNED: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
    if frame >= 300
        && crate::hdr::hdr_active()
        && wanted()
        && DRAWS.load(Relaxed) == 0
        && !WARNED.swap(true, Relaxed)
    {
        tracing::warn!(
            frame,
            "RenoDX: HDR10 is active for 300+ frames with 0 RenoDX shader hook draws — check shader translation or clear shader cache"
        );
    }
}

/// Active tone mapper display name (`Vanilla`, `Vanilla+`, `PhotopicDRT`, `PsychoV-37`, `SDR`).
pub fn active_mapper_name() -> &'static str {
    start();
    ["Vanilla", "Vanilla+", "PhotopicDRT", "PsychoV-37", "SDR"]
        .get(get(Field::ToneMapper).round() as usize)
        .copied()
        .unwrap_or("PhotopicDRT")
}

/// Draws of replacements given the constants, since the start (the log).
pub(crate) static DRAWS: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_dwords_in_the_shaders_order() {
        assert_eq!(Field::HeapViewSlot as usize, 3);
        assert_eq!(Field::Blowout as usize, 9);
        assert_eq!(Field::Flare as usize, 10);
        assert_eq!(Field::GradeStrength as usize, 11);
        assert_eq!(Field::GamutTarget as usize, 12);
        assert_eq!(Field::UiNits as usize, 13);
        assert_eq!(Field::Vignette as usize, 14);
        assert_eq!(Field::Flags as usize, 15);
        assert_eq!(Field::GamutToXyz00 as usize, 16);
        assert_eq!(Field::Reserved24 as usize, 24);
        assert_eq!(Field::VignetteOverride as usize, 25);
        assert_eq!(Field::GamutToXyz22 as usize, 26);
        assert_eq!(Field::ScotopicShift as usize, 27);
        assert_eq!(Field::Bloom as usize, 28);
        assert_eq!(Field::LensFlares as usize, 29);
        assert_eq!(Field::DynamicGradient as usize, 30);
        assert_eq!(Field::LocalExposureShadowContrast as usize, 31);
        assert_eq!(Field::LocalExposureHighlightContrast as usize, 32);
        assert_eq!(Field::LocalExposureDetailContrast as usize, 33);
        assert!(Field::LocalExposureDetailContrast as usize + 1 <= LAYER_CONSTANTS_DWORDS as usize);

        assert_eq!(tone_mapper_of("vanilla"), Some(0.0));
        assert_eq!(tone_mapper_of("game"), Some(0.0));
        assert_eq!(tone_mapper_of("vanilla_plus"), Some(1.0));
        assert_eq!(tone_mapper_of("vanilla+"), Some(1.0));
        assert_eq!(tone_mapper_of("photopic_drt"), Some(2.0));
        assert_eq!(tone_mapper_of("PhotopicDRT"), Some(2.0));
        assert_eq!(tone_mapper_of("psychov"), Some(3.0));
        assert_eq!(tone_mapper_of("psychov-37"), Some(3.0));
        assert_eq!(tone_mapper_of("sdr"), Some(4.0));
        assert_eq!(tone_mapper_of("off"), Some(0.0));
        assert_eq!(tone_mapper_of("unknown"), None);
    }

    #[test]
    fn gamut_target_populates_matrix_and_rejects_direct_matrix_writes() {
        assert_eq!(gamut_target_of("auto"), Some(0.0));
        assert_eq!(gamut_target_of("edid"), Some(0.0));
        assert_eq!(gamut_target_of("dci_p3"), Some(1.0));
        assert_eq!(gamut_target_of("DCI-P3"), Some(1.0));
        assert_eq!(gamut_target_of("bt2020"), Some(2.0));
        assert_eq!(gamut_target_of("bt.2020"), Some(2.0));
        assert_eq!(gamut_target_of("bogus"), None);

        let prev = value(Field::GamutTarget);
        set(Field::GamutTarget, 1.0);
        let p3 = constants();
        assert_eq!(f32::from_bits(p3[Field::GamutToXyz00 as usize]), crate::hdr::GAMUT_DCI_P3[0]);
        assert_eq!(f32::from_bits(p3[Field::GamutToXyz22 as usize]), crate::hdr::GAMUT_DCI_P3[8]);

        // Direct writes to computed matrix slots must be ignored.
        ask(Field::GamutToXyz00 as u8, Some(99.0));
        let p3_after = constants();
        assert_eq!(f32::from_bits(p3_after[Field::GamutToXyz00 as usize]), crate::hdr::GAMUT_DCI_P3[0]);

        set(Field::GamutTarget, 2.0);
        let bt = constants();
        assert_eq!(f32::from_bits(bt[Field::GamutToXyz00 as usize]), crate::hdr::GAMUT_BT2020[0]);
        assert_eq!(f32::from_bits(bt[Field::GamutToXyz22 as usize]), crate::hdr::GAMUT_BT2020[8]);

        set(Field::GamutTarget, prev);
    }

    #[test]
    fn ui_nits_is_independent_of_overlay_paper_white_and_clamps() {
        let prev_overlay = crate::hdr::paper_white();
        let prev_ui = value(Field::UiNits);

        crate::hdr::set_paper_white(240.0);
        set(Field::UiNits, 180.0);
        assert_eq!(crate::hdr::paper_white(), 240.0);
        assert_eq!(f32::from_bits(constants()[Field::UiNits as usize]), 180.0);

        ask(Field::UiNits as u8, Some(150.0));
        assert_eq!(crate::hdr::paper_white(), 240.0);
        assert_eq!(f32::from_bits(constants()[Field::UiNits as usize]), 150.0);

        set(Field::UiNits, 999.0);
        assert_eq!(f32::from_bits(constants()[Field::UiNits as usize]), 500.0);
        set(Field::UiNits, 10.0);
        assert_eq!(f32::from_bits(constants()[Field::UiNits as usize]), 48.0);

        ask(Field::UiNits as u8, None);
        assert_eq!(crate::hdr::paper_white(), 240.0);
        assert_eq!(value(Field::UiNits), f32::from_bits(DEFAULTS[Field::UiNits as usize].load(Relaxed)));

        crate::hdr::set_paper_white(prev_overlay);
        set(Field::UiNits, prev_ui);
    }

    #[test]
    fn set_and_ask_clamp_ranges_and_ignore_non_finite_values() {
        let prev_exp = value(Field::Exposure);
        let prev_bloom = value(Field::Bloom);
        let prev_game = value(Field::GameNits);

        set(Field::Exposure, 9.0);
        assert_eq!(value(Field::Exposure), 2.0);
        set(Field::Exposure, f32::NAN);
        assert_eq!(value(Field::Exposure), 2.0);
        set(Field::Exposure, -3.0);
        assert_eq!(value(Field::Exposure), 0.0);

        ask(Field::Bloom as u8, Some(5.0));
        assert_eq!(value(Field::Bloom), 1.0);
        ask(Field::Bloom as u8, Some(-1.0));
        assert_eq!(value(Field::Bloom), 0.0);
        ask(Field::Bloom as u8, Some(f64::INFINITY));
        assert_eq!(value(Field::Bloom), 1.0); // None-branch restores default (1.0)

        ask(Field::GameNits as u8, Some(10.0));
        assert_eq!(value(Field::GameNits), 48.0);
        ask(Field::GameNits as u8, Some(999.0));
        assert_eq!(value(Field::GameNits), 500.0);

        set(Field::Exposure, prev_exp);
        set(Field::Bloom, prev_bloom);
        set(Field::GameNits, prev_game);
    }
}

#[cfg(test)]
mod vignette_tests {
    use super::{Field, ask, constants, initial_vignette, set_vignette_off, vignette_strength};

    #[test]
    fn screen_vignette_sets_startup_strength() {
        assert_eq!(initial_vignette(false, None), 1.0);
        assert_eq!(initial_vignette(false, Some(0.25)), 0.25);
        assert_eq!(initial_vignette(true, None), 0.0);
        assert_eq!(initial_vignette(true, Some(0.25)), 0.0);
    }

    static SERIAL: std::sync::Mutex<()> = std::sync::Mutex::new(());

    #[test]
    fn runtime_vignette_toggle_sets_override_even_when_tonemap_is_off() {
        let _serial = SERIAL.lock().unwrap_or_else(|e| e.into_inner());
        let prev_tm = super::value(Field::ToneMapper);
        let prev_vig = vignette_strength();
        ask(Field::ToneMapper as u8, Some(-1.0));
        set_vignette_off(true);
        let c = constants();
        assert_eq!(f32::from_bits(c[Field::Flags as usize]), 0.0);
        assert_eq!(f32::from_bits(c[Field::Vignette as usize]), 0.0);
        assert_eq!(f32::from_bits(c[Field::VignetteOverride as usize]), 1.0);

        set_vignette_off(false);
        let c2 = constants();
        assert_eq!(f32::from_bits(c2[Field::Vignette as usize]), 1.0);
        assert_eq!(f32::from_bits(c2[Field::VignetteOverride as usize]), 0.0);

        ask(Field::Vignette as u8, Some(0.0));
        let c3 = constants();
        assert_eq!(f32::from_bits(c3[Field::Vignette as usize]), 0.0);
        assert_eq!(f32::from_bits(c3[Field::VignetteOverride as usize]), 1.0);

        ask(Field::Vignette as u8, None);
        ask(Field::ToneMapper as u8, Some(f64::from(prev_tm)));
        let _ = prev_vig;
    }

    fn composite_mask(mask: f32, c: &[u32], joined_hdr_draw: bool) -> f32 {
        let at = |field: Field| f32::from_bits(c[field as usize]);
        let on = at(Field::VignetteOverride) > 0.5 || (joined_hdr_draw && at(Field::Flags) > 0.5);
        if on { mask * at(Field::Vignette).clamp(0.0, 1.0) } else { mask }
    }

    #[test]
    fn an_armed_composite_keeps_the_vanilla_mask_until_the_switch_and_follows_it_both_ways() {
        let _serial = SERIAL.lock().unwrap_or_else(|e| e.into_inner());
        let prev_tm = super::value(Field::ToneMapper);
        ask(Field::ToneMapper as u8, Some(-1.0));
        ask(Field::Vignette as u8, Some(1.0));
        set_vignette_off(false);
        let masks = [0.0f32, 0.137, 0.5, 0.731, 1.0];

        let on = constants();
        assert_eq!(f32::from_bits(on[Field::Flags as usize]), 0.0);
        for mask in masks {
            assert_eq!(composite_mask(mask, &on, false).to_bits(), mask.to_bits(), "vignette on, mask {mask}");
        }

        set_vignette_off(true);
        let off = constants();
        for mask in masks {
            assert_eq!(composite_mask(mask, &off, false), 0.0, "vignette off, mask {mask}");
        }

        set_vignette_off(false);
        let back = constants();
        for mask in masks {
            assert_eq!(composite_mask(mask, &back, false).to_bits(), mask.to_bits(), "vignette on again, mask {mask}");
        }

        ask(Field::Vignette as u8, None);
        ask(Field::ToneMapper as u8, Some(f64::from(prev_tm)));
    }

    #[test]
    fn vignette_cb_target_covers_composite_bilateral_grid_and_late_composites() {
        use super::{
            BILATERAL_GRID_SHADER, COMPOSITE_VARIANTS, LATE_COMPOSITE_ENTRY9, LATE_COMPOSITE_ENTRY10,
            VignetteCbTarget, vignette_cb_target,
        };
        for &h in COMPOSITE_VARIANTS {
            assert_eq!(
                vignette_cb_target(h),
                Some(VignetteCbTarget { table_slot: 1, entry_idx: 42, patch_start: 592 }),
                "PS_Composite {h}"
            );
        }
        assert_eq!(
            vignette_cb_target(BILATERAL_GRID_SHADER),
            Some(VignetteCbTarget { table_slot: 1, entry_idx: 4, patch_start: 16 }),
        );
        for &h in LATE_COMPOSITE_ENTRY9 {
            assert_eq!(
                vignette_cb_target(h),
                Some(VignetteCbTarget { table_slot: 1, entry_idx: 9, patch_start: 592 }),
                "late composite entry 9 {h}"
            );
        }
        for &h in LATE_COMPOSITE_ENTRY10 {
            assert_eq!(
                vignette_cb_target(h),
                Some(VignetteCbTarget { table_slot: 1, entry_idx: 10, patch_start: 592 }),
                "late composite entry 10 {h}"
            );
        }
        assert_eq!(vignette_cb_target("0000000000000000"), None);
        assert_eq!(vignette_cb_target("088013d3dd53cab2"), None);
    }

    #[test]
    fn vignette_cb_patch_mode_preserves_dynamic_gradient_in_hdr() {
        use super::{VignetteCbPatch, vignette_cb_patch_for};

        assert_eq!(vignette_cb_patch_for(true, 1.0, 1.0), VignetteCbPatch::None);
        assert_eq!(vignette_cb_patch_for(true, 0.5, 0.0), VignetteCbPatch::None);
        assert_eq!(vignette_cb_patch_for(true, 0.0, 1.0), VignetteCbPatch::RadialOnly);
        assert_eq!(vignette_cb_patch_for(true, 0.0, 0.25), VignetteCbPatch::RadialOnly);
        assert_eq!(vignette_cb_patch_for(true, 0.0, 0.0), VignetteCbPatch::RadialAndGradient);
        assert_eq!(vignette_cb_patch_for(false, 1.0, 1.0), VignetteCbPatch::None);
        assert_eq!(vignette_cb_patch_for(false, 0.0, 1.0), VignetteCbPatch::RadialAndGradient);
    }

    #[test]
    fn master_vignette_toggle_preserves_slider_strength() {
        use super::{get, set_vignette_enabled};

        let _serial = SERIAL.lock().unwrap_or_else(|e| e.into_inner());
        let prev_tm = super::value(Field::ToneMapper);
        ask(Field::ToneMapper as u8, Some(2.0));
        set_vignette_enabled(true, 0.42);
        assert!((vignette_strength() - 0.42).abs() < 1e-5);
        assert!((get(Field::Vignette) - 0.42).abs() < 1e-5);

        set_vignette_enabled(false, 0.42);
        assert_eq!(vignette_strength(), 0.0);
        assert!((get(Field::Vignette) - 0.42).abs() < 1e-5);
        let c_off = constants();
        assert_eq!(f32::from_bits(c_off[Field::Vignette as usize]), 0.0);
        assert_eq!(f32::from_bits(c_off[Field::VignetteOverride as usize]), 1.0);

        set_vignette_enabled(true, get(Field::Vignette));
        assert!((vignette_strength() - 0.42).abs() < 1e-5);
        let c_on = constants();
        assert!((f32::from_bits(c_on[Field::Vignette as usize]) - 0.42).abs() < 1e-5);
        assert_eq!(f32::from_bits(c_on[Field::VignetteOverride as usize]), 1.0);

        ask(Field::Vignette as u8, None);
        ask(Field::ToneMapper as u8, Some(f64::from(prev_tm)));
    }

    #[test]
    fn non_finite_vignette_and_gamut_revert_stay_safe() {
        use super::{get, set_vignette_enabled};

        let _serial = SERIAL.lock().unwrap_or_else(|e| e.into_inner());
        set_vignette_enabled(true, f32::NAN);
        assert!(get(Field::Vignette).is_finite());
        assert_eq!(get(Field::Vignette), 1.0);
        set_vignette_enabled(true, f32::INFINITY);
        assert_eq!(get(Field::Vignette), 1.0);
        ask(Field::Vignette as u8, None);

        ask(Field::GamutTarget as u8, Some(2.0));
        assert_eq!(get(Field::GamutTarget), 2.0);
        ask(Field::GamutTarget as u8, None);
        assert_eq!(
            get(Field::GamutTarget),
            f32::from_bits(super::DEFAULTS[Field::GamutTarget as usize].load(super::Relaxed))
        );
    }
}
