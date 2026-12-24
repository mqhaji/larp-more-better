//! RenoDX HDR badge, dependency, section header, label, and reset helpers for the launcher UI.

use larp_settings::lmb_config::{DisplayConfig, LmbConfig};

pub(super) fn is_renodx_key(key: &str) -> bool {
    key.starts_with("hdr_") && key != "hdr" && key != "hdr_overlay_nits"
}

pub(super) fn disabled_by_dependency(cfg: &LmbConfig, key: &str) -> bool {
    key == "hdr_vignette" && !cfg.graphics.vignette
}

pub(super) fn badge(cfg: &LmbConfig, key: &str) -> Option<&'static str> {
    if key == "hdr_overlay_nits" {
        return (!cfg.display.hdr).then_some("Requires HDR output");
    }
    if !is_renodx_key(key) {
        return None;
    }
    if !cfg.display.hdr {
        return Some("Requires HDR output");
    }
    if key == "hdr_vignette" && !cfg.graphics.vignette {
        return Some("Vignette off in Graphics");
    }
    let tm = cfg.display.hdr_tonemap.as_str();
    match key {
        "hdr_peak_auto" | "hdr_peak_nits" if matches!(tm, "vanilla" | "sdr") => {
            Some("HDR mapper only")
        }
        "hdr_peak_nits" if cfg.display.hdr_peak_auto => Some("Auto peak active"),
        "hdr_paper_white" | "hdr_ui_nits" if tm == "vanilla" => Some("Custom mapper only"),
        "hdr_highlights" | "hdr_shadows" | "hdr_contrast" | "hdr_saturation"
            if !matches!(tm, "photopic_drt" | "psychov") =>
        {
            Some("Photopic / PsychoV")
        }
        "hdr_blowout" | "hdr_black_floor" | "hdr_gamut_target" if tm != "photopic_drt" => {
            Some("PhotopicDRT only")
        }
        _ => None,
    }
}

pub(super) fn section_header(key: &str) -> Option<&'static str> {
    match key {
        "hdr_tonemap" => Some("RENODX · TONE MAPPING & OUTPUT"),
        "hdr_exposure" => Some("RENODX · COLOR GRADING"),
        "hdr_local_exposure_shadow" => Some("RENODX · LOCAL EXPOSURE"),
        "hdr_bloom" => Some("RENODX · EFFECTS"),
        _ => None,
    }
}

pub(super) fn reset_display_defaults(display: &mut DisplayConfig) {
    let def = DisplayConfig::default();
    display.hdr_tonemap = def.hdr_tonemap;
    display.hdr_peak_auto = def.hdr_peak_auto;
    display.hdr_peak_nits = def.hdr_peak_nits;
    display.hdr_paper_white = def.hdr_paper_white;
    display.hdr_ui_nits = def.hdr_ui_nits;
    display.hdr_gamut_target = def.hdr_gamut_target;
    display.hdr_exposure = def.hdr_exposure;
    display.hdr_highlights = def.hdr_highlights;
    display.hdr_shadows = def.hdr_shadows;
    display.hdr_contrast = def.hdr_contrast;
    display.hdr_saturation = def.hdr_saturation;
    display.hdr_blowout = def.hdr_blowout;
    display.hdr_black_floor = def.hdr_black_floor;
    display.hdr_grade_strength = def.hdr_grade_strength;
    display.hdr_scotopic_shift = def.hdr_scotopic_shift;
    display.hdr_local_exposure_shadow = def.hdr_local_exposure_shadow;
    display.hdr_local_exposure_highlight = def.hdr_local_exposure_highlight;
    display.hdr_local_exposure_detail = def.hdr_local_exposure_detail;
    display.hdr_bloom = def.hdr_bloom;
    display.hdr_lens_flares = def.hdr_lens_flares;
    display.hdr_dynamic_gradient = def.hdr_dynamic_gradient;
    display.hdr_vignette = def.hdr_vignette;
}

pub(super) fn format_slider_label(key: &str, raw: &str) -> Option<String> {
    if key == "hdr_exposure" {
        let v = raw.parse::<f64>().unwrap_or(100.0) / 100.0;
        Some(format!("{v:.2}"))
    } else {
        None
    }
}

pub(super) fn format_choice_label(key: &str, raw: &str) -> Option<&'static str> {
    match (key, raw) {
        ("hdr_tonemap", "vanilla" | "game") => Some("Vanilla (Game)"),
        ("hdr_tonemap", "vanilla_plus") => Some("Vanilla+"),
        ("hdr_tonemap", "photopic_drt") => Some("PhotopicDRT"),
        ("hdr_tonemap", "psychov") => Some("PsychoV-37"),
        ("hdr_tonemap", "sdr") => Some("SDR"),
        ("hdr_gamut_target", "auto") => Some("Auto (EDID)"),
        ("hdr_gamut_target", "dci_p3") => Some("DCI-P3"),
        ("hdr_gamut_target", "bt2020") => Some("BT.2020"),
        _ => None,
    }
}
