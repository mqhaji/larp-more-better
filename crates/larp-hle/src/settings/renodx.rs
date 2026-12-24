//! RenoDX HDR status notes, live kept-setting bridges, and reset helpers for the settings layer.

use larp_ingame_ui::line::Line;
use larp_ingame_ui::settings::{SettingId, peak_nits_to_index, value};

use super::State;
use super::overlay::{opt, vignette_live};

pub(super) fn hdr_gamut_note() -> Option<Line<64>> {
    if !larp_gpu::hdr::hdr_active() {
        return None;
    }
    Some(match larp_gpu::hdr::edid_primaries() {
        Some([r, g, b]) => Line::format(format_args!(
            "EDID: R({:.3}, {:.3}) G({:.3}, {:.3}) B({:.3}, {:.3})",
            r[0], r[1], g[0], g[1], b[0], b[1]
        )),
        None => Line::format(format_args!("EDID: none (using BT.2020 fallback)")),
    })
}

pub(super) fn status_line() -> Option<Line<64>> {
    if !larp_gpu::hdr::hdr_enabled() {
        return Some(Line::format(format_args!("Off · Enable HDR Output")));
    }
    if !larp_gpu::hdr::hdr_active() {
        return Some(Line::format(format_args!("Inactive · Windows HDR off")));
    }
    if larp_gpu::tonemap::draws() == 0 {
        return Some(Line::format(format_args!("Waiting for HDR frame")));
    }
    let mapper = larp_gpu::tonemap::active_mapper_name();
    let peak = larp_gpu::tonemap::peak_in_use().round() as u32;
    let auto = if larp_gpu::tonemap::peak_auto() { " EDID" } else { "" };
    Some(Line::format(format_args!("Active · {mapper} · {peak} nits{auto}")))
}

pub(super) fn saved_vignette_strength(s: &State) -> f32 {
    opt(s, "hdr_vignette")
        .ok()
        .and_then(|o| {
            s.opts[o]
                .written()
                .or_else(|| s.opts[o].running.map(|i| s.opts[o].def.choices[i].value))
        })
        .map_or(1.0, |v| (v as f32).clamp(0.0, 1.0))
}

pub(super) fn apply_live_kept(s: &State, id: SettingId, v: u16) -> bool {
    match id {
        SettingId::Vignette if vignette_live() => {
            larp_gpu::tonemap::set_vignette_enabled(v == value::ON, saved_vignette_strength(s));
            true
        }
        SettingId::HdrPeakAuto => {
            larp_gpu::tonemap::set_peak_auto(v == value::ON);
            true
        }
        _ => false,
    }
}

pub(super) fn reset_pairs() -> Vec<(SettingId, u16)> {
    let edid_peak_nits = larp_gpu::hdr::edid_peak_nits()
        .unwrap_or(1000.0)
        .clamp(48.0, 10000.0)
        .round() as u16;
    let edid_peak_idx = peak_nits_to_index(f32::from(edid_peak_nits));
    larp_ingame_ui::renodx::RENODX_RESET_IDS
        .iter()
        .map(|&id| {
            let val = if id == SettingId::HdrPeak {
                edid_peak_idx
            } else {
                id.default_index(edid_peak_nits)
            };
            (id, val)
        })
        .collect()
}
