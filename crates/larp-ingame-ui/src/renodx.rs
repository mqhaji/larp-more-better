//! RenoDX HDR metadata, ordering, section headers, and dimming rules for the F10 overlay.

use crate::settings::{SettingId, Settings, peak_nits_to_index, value};

/// True for RenoDX HDR tone mapping, grading, and effects controls
/// (distinct from the built-in `Hdr` output toggle and `HdrOverlayNits`).
pub fn is_renodx(id: SettingId) -> bool {
    matches!(
        id,
        SettingId::HdrTonemap
            | SettingId::HdrPeakAuto
            | SettingId::HdrPeak
            | SettingId::HdrPaperWhite
            | SettingId::HdrUiNits
            | SettingId::HdrGamutTarget
            | SettingId::HdrExposure
            | SettingId::HdrHighlights
            | SettingId::HdrShadows
            | SettingId::HdrContrast
            | SettingId::HdrSaturation
            | SettingId::HdrBlowout
            | SettingId::HdrBlackFloor
            | SettingId::HdrGradeStrength
            | SettingId::HdrScotopicShift
            | SettingId::HdrLocalExposureShadow
            | SettingId::HdrLocalExposureHighlight
            | SettingId::HdrLocalExposureDetail
            | SettingId::HdrBloom
            | SettingId::HdrLensFlares
            | SettingId::HdrDynamicGradient
            | SettingId::HdrVignette
    )
}

/// Canonical list of RenoDX controls reset by `Reset RenoDX Settings`
/// (excludes the built-in `Hdr` output toggle and `HdrOverlayNits`).
pub const RENODX_RESET_IDS: &[SettingId] = &[
    SettingId::HdrTonemap,
    SettingId::HdrPeakAuto,
    SettingId::HdrPeak,
    SettingId::HdrPaperWhite,
    SettingId::HdrUiNits,
    SettingId::HdrGamutTarget,
    SettingId::HdrExposure,
    SettingId::HdrHighlights,
    SettingId::HdrShadows,
    SettingId::HdrContrast,
    SettingId::HdrSaturation,
    SettingId::HdrBlowout,
    SettingId::HdrBlackFloor,
    SettingId::HdrGradeStrength,
    SettingId::HdrScotopicShift,
    SettingId::HdrLocalExposureShadow,
    SettingId::HdrLocalExposureHighlight,
    SettingId::HdrLocalExposureDetail,
    SettingId::HdrBloom,
    SettingId::HdrLensFlares,
    SettingId::HdrDynamicGradient,
    SettingId::HdrVignette,
];

/// Explicit presentation order for `Tab::DisplayHdr`: built-in display output
/// controls first, followed by the RenoDX tone mapping, grading, local
/// exposure, and effects sections.
pub const DISPLAY_HDR_ORDER: &[SettingId] = &[
    // Display
    SettingId::Resolution,
    SettingId::WindowMode,
    SettingId::Refresh,
    SettingId::Vsync,
    SettingId::NoTearing,
    SettingId::FramePacing,
    SettingId::SyncInterval,
    SettingId::BackgroundFps,
    SettingId::Hdr,
    SettingId::HdrOverlayNits,
    // RenoDX — Tone Mapping & Output
    SettingId::HdrTonemap,
    SettingId::HdrPeakAuto,
    SettingId::HdrPeak,
    SettingId::HdrPaperWhite,
    SettingId::HdrUiNits,
    SettingId::HdrGamutTarget,
    // RenoDX — Color Grading
    SettingId::HdrExposure,
    SettingId::HdrHighlights,
    SettingId::HdrShadows,
    SettingId::HdrContrast,
    SettingId::HdrSaturation,
    SettingId::HdrBlowout,
    SettingId::HdrBlackFloor,
    SettingId::HdrGradeStrength,
    SettingId::HdrScotopicShift,
    // RenoDX — Local Exposure
    SettingId::HdrLocalExposureShadow,
    SettingId::HdrLocalExposureHighlight,
    SettingId::HdrLocalExposureDetail,
    // RenoDX — Effects
    SettingId::HdrBloom,
    SettingId::HdrLensFlares,
    SettingId::HdrDynamicGradient,
    SettingId::HdrVignette,
];

/// Neutral default option index for `id`, using live display EDID peak
/// luminance for `HdrPeak`.
pub fn default_index(id: SettingId, display_peak_nits: u16) -> u16 {
    if id == SettingId::HdrPeak {
        peak_nits_to_index(f32::from(display_peak_nits))
    } else {
        id.spec().default
    }
}

/// Returns `Some(reason)` when an HDR/RenoDX control is disabled by the active
/// HDR toggle, tone mapper, auto-peak setting, or Graphics vignette toggle.
pub fn row_disabled_reason(settings: &Settings, id: SettingId) -> Option<&'static str> {
    if is_renodx(id) && settings.known(SettingId::Hdr) == Some(value::OFF) {
        return Some("Requires HDR Output");
    }
    let hdr_tm = settings.known(SettingId::HdrTonemap);
    match id {
        SettingId::HdrOverlayNits if settings.known(SettingId::Hdr) == Some(value::OFF) => {
            Some("Requires HDR Output")
        }
        // Per-tone-mapper RenoDX slider dimming (options: 0 Vanilla, 1 Vanilla+,
        // 2 PhotopicDRT, 3 PsychoV-37, 4 SDR).
        SettingId::HdrPeakAuto if matches!(hdr_tm, Some(0 | 4)) => Some("HDR mapper only"),
        SettingId::HdrPeak if matches!(hdr_tm, Some(0 | 4)) => Some("HDR mapper only"),
        SettingId::HdrPeak if settings.known(SettingId::HdrPeakAuto) == Some(value::ON) => {
            Some("Auto peak active")
        }
        SettingId::HdrPaperWhite | SettingId::HdrUiNits if hdr_tm == Some(0) => {
            Some("Custom mapper only")
        }
        SettingId::HdrHighlights
        | SettingId::HdrShadows
        | SettingId::HdrContrast
        | SettingId::HdrSaturation
            if hdr_tm.is_some_and(|tm| !matches!(tm, 2 | 3)) =>
        {
            Some("Photopic / PsychoV")
        }
        SettingId::HdrBlowout | SettingId::HdrBlackFloor | SettingId::HdrGamutTarget
            if hdr_tm.is_some_and(|tm| tm != 2) =>
        {
            Some("PhotopicDRT only")
        }
        SettingId::HdrVignette if settings.known(SettingId::Vignette) == Some(value::OFF) => {
            Some("Vignette off in Graphics")
        }
        _ => None,
    }
}

/// Section header displayed directly above `id` inside `Tab::DisplayHdr`.
pub fn section_header(id: SettingId) -> Option<(&'static str, &'static str)> {
    match id {
        SettingId::HdrTonemap => Some(("RENODX", "Tone Mapping & Output")),
        SettingId::HdrExposure => Some(("RENODX · COLOR GRADING", "")),
        SettingId::HdrLocalExposureShadow => Some(("RENODX · LOCAL EXPOSURE", "")),
        SettingId::HdrBloom => Some(("RENODX · EFFECTS", "")),
        _ => None,
    }
}
