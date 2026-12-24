//! HDR10 presentation (`LARP_HDR=1`): queries the host display's HDR luminance
//! via `IDXGIOutput6::GetDesc1` for `XDisplayTryEnableHdrMode` and configures
//! the swap chain color space (`DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020`).
//!
//! HDR10 / ST 2084 display helpers and PQ transfer tests (GPL-3.0-or-later).

use std::sync::{OnceLock, RwLock};
use std::sync::atomic::{AtomicBool, AtomicU32, AtomicU64, Ordering};

use windows::Win32::Graphics::Dxgi::Common::{
    DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020, DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709,
    DXGI_FORMAT, DXGI_FORMAT_R10G10B10A2_UNORM,
};
use windows::Win32::Graphics::Dxgi::{
    CreateDXGIFactory1, DXGI_HDR_METADATA_HDR10, DXGI_HDR_METADATA_TYPE_HDR10, DXGI_OUTPUT_DESC1,
    IDXGIFactory1, IDXGIOutput6, IDXGISwapChain3, IDXGISwapChain4,
};
use windows::core::Interface;

static HDR_ACTIVE: AtomicBool = AtomicBool::new(false);
static SWAP_CHAIN_CONFIGURED: AtomicBool = AtomicBool::new(false);

#[derive(Clone, Copy)]
struct Settings {
    output: bool,
    tonemap: bool,
    join: bool,
    vignette_off: bool,
    vignette_hook: bool,
}

fn settings() -> &'static Settings {
    static SETTINGS: OnceLock<Settings> = OnceLock::new();
    SETTINGS.get_or_init(|| {
        let get = |name| std::env::var(name).ok();
        let settings = settings_from(
            get("LARP_HDR").as_deref(),
            get("LARP_HDR_TONEMAP").as_deref(),
            get("LARP_HDR_JOIN").as_deref(),
            get("LARP_VIGNETTE").as_deref(),
            get("LARP_NO_VIGNETTE").as_deref(),
            get("LARP_HDR_VIGNETTE").as_deref(),
        );
        let vignette_hook = vignette_hook(settings.vignette_off, get("LARP_VIGNETTE_RUNTIME").as_deref());
        larp_shader::emit::hdr_join::set(settings.join, vignette_hook);
        Settings { vignette_hook, ..settings }
    })
}

fn vignette_hook(vignette_off: bool, runtime: Option<&str>) -> bool {
    vignette_off || runtime.is_none() || runtime.and_then(parse_bool_flag) == Some(true)
}

fn vignette_switchable(settings: &Settings) -> bool {
    settings.join || settings.vignette_hook
}

fn parse_bool_flag(value: &str) -> Option<bool> {
    match value.trim().to_ascii_lowercase().as_str() {
        "1" | "on" | "true" | "yes" => Some(true),
        "0" | "off" | "false" | "no" => Some(false),
        _ => None,
    }
}

fn settings_from(
    hdr: Option<&str>,
    _tonemap: Option<&str>,
    join: Option<&str>,
    vignette: Option<&str>,
    no_vignette: Option<&str>,
    _hdr_vignette: Option<&str>,
) -> Settings {
    let output = hdr.is_some_and(asked_on);
    let tonemap = output;
    let join = tonemap && !join.is_some_and(|v| v.trim() == "0");
    let vignette_off = match vignette.and_then(parse_bool_flag) {
        Some(false) => true,
        Some(true) => false,
        None => no_vignette.and_then(parse_bool_flag) == Some(true),
    };
    Settings { output, tonemap, join, vignette_off, vignette_hook: vignette_off }
}

/// Whether HDR10 output was opted in via the launch settings.
pub fn hdr_enabled() -> bool {
    settings().output
}

pub(crate) fn tonemap_enabled() -> bool {
    settings().tonemap
}

pub(crate) fn vignette_off() -> bool {
    settings().vignette_off
}

pub(crate) fn vignette_switchable_at_runtime() -> bool {
    vignette_switchable(settings())
}

/// Whether a `LARP_HDR` value asks for HDR10: `1`, the spaces around it
/// left out (a cmd line's `set LARP_HDR=1 && ...` leaves `1 `, which kept
/// HDR off with nothing said), as `LARP_HDR_PAPER_WHITE` is read.
fn asked_on(value: &str) -> bool {
    value.trim() == "1"
}

/// Whether the swap chain is currently presenting in HDR10 (PQ / BT.2020).
pub fn hdr_active() -> bool {
    HDR_ACTIVE.load(Ordering::Relaxed)
}

/// True when HDR10 is actively presenting, or before the first swap-chain setup
/// when HDR output was requested and the active display supports HDR10.
pub(crate) fn hdr_presenting_or_pending() -> bool {
    if SWAP_CHAIN_CONFIGURED.load(Ordering::Relaxed) {
        hdr_active()
    } else {
        hdr_enabled() && display_info().is_some()
    }
}

/// LARP overlay and performance HUD brightness in nits on an HDR10 output
/// (`LARP_HDR_OVERLAY_NITS`, falling back to legacy `LARP_HDR_PAPER_WHITE`,
/// 48..=500, default 203; changed live by [`set_paper_white`]).
pub fn paper_white() -> f32 {
    let set = PAPER_WHITE_SET.load(Ordering::Relaxed);
    if set != 0 {
        return f32::from_bits(set);
    }
    static NITS: OnceLock<f32> = OnceLock::new();
    *NITS.get_or_init(|| {
        std::env::var("LARP_HDR_OVERLAY_NITS")
            .ok()
            .or_else(|| std::env::var("LARP_HDR_PAPER_WHITE").ok())
            .and_then(|s| s.trim().parse::<f32>().ok())
            .filter(|v| v.is_finite())
            .unwrap_or(203.0)
            .clamp(48.0, 500.0)
    })
}

static PAPER_WHITE_SET: std::sync::atomic::AtomicU32 = std::sync::atomic::AtomicU32::new(0);

/// The HUD's diffuse white from now on (48 to 500 nits), the next frame's.
pub fn set_paper_white(nits: f32) {
    if nits.is_finite() {
        PAPER_WHITE_SET.store(nits.clamp(48.0, 500.0).to_bits(), Ordering::Relaxed);
    }
}

/// Sentinel for `PEAK_NITS_SET` when the user explicitly clears peak nits back to auto/EDID.
const PEAK_NITS_AUTO: u32 = u32::MAX;
static PEAK_NITS_SET: AtomicU32 = AtomicU32::new(0);

/// Updates the HDR display peak luminance override reported by [`display_info`].
/// `Some(n)` with `n > 0` sets an explicit peak in `48..=10000` nits; `Some(0.0)` switches
/// to auto (EDID / `LARP_HDR_MAX_NITS`); `None` reverts to launch environment variables.
pub fn set_peak_nits(nits: Option<f32>) {
    store_peak(&PEAK_NITS_SET, &METADATA_GENERATION, peak_raw(nits));
}

fn peak_raw(nits: Option<f32>) -> u32 {
    match nits {
        Some(n) if n.is_finite() && n > 0.0 => n.clamp(48.0, 10_000.0).to_bits(),
        Some(n) if n == 0.0 => PEAK_NITS_AUTO,
        _ => 0,
    }
}

static METADATA_GENERATION: AtomicU64 = AtomicU64::new(0);
static METADATA_APPLIED: AtomicU64 = AtomicU64::new(0);
/// Active mastering gamut target for HDR10 metadata (0 = Auto/EDID, 1 = DCI-P3, 2 = BT.2020).
static GAMUT_TARGET_META: AtomicU32 = AtomicU32::new(0);
static OUTPUT_POLL_COUNTER: AtomicU32 = AtomicU32::new(0);

/// Updates the mastering gamut target advertised in HDR10 static metadata
/// (`0` = Auto/EDID, `1` = DCI-P3, `2` = BT.2020).
pub(crate) fn set_gamut_target(mode: u32) {
    let clamped = mode.min(2);
    if GAMUT_TARGET_META.swap(clamped, Ordering::Relaxed) != clamped {
        METADATA_GENERATION.fetch_add(1, Ordering::Relaxed);
    }
}

fn store_peak(peak: &AtomicU32, generation: &AtomicU64, raw: u32) {
    if peak.swap(raw, Ordering::Relaxed) != raw {
        generation.fetch_add(1, Ordering::Relaxed);
    }
}

fn pending_metadata(generation: &AtomicU64, applied: &AtomicU64) -> Option<u64> {
    let now = generation.load(Ordering::Relaxed);
    (applied.load(Ordering::Relaxed) != now).then_some(now)
}

pub(crate) fn refresh_metadata_if_needed(swap_chain: &IDXGISwapChain3) {
    // Poll the swap chain's containing output every ~60 presents so moving the
    // window across monitors or updating Windows HDR Calibration updates EDID
    // peak and primaries live without per-frame DXGI overhead.
    if hdr_enabled() && OUTPUT_POLL_COUNTER.fetch_add(1, Ordering::Relaxed).is_multiple_of(60) {
        refresh_output(swap_chain);
    }
    let Some(generation) = pending_metadata(&METADATA_GENERATION, &METADATA_APPLIED) else { return };
    if hdr_active() && set_metadata(swap_chain) {
        tracing::info!(
            peak_nits = display_info().map(|[_, max, _]| max),
            gamut_target = GAMUT_TARGET_META.load(Ordering::Relaxed),
            "swap chain: HDR10 metadata updated"
        );
    }
    METADATA_APPLIED.store(generation, Ordering::Relaxed);
}

fn set_metadata(swap_chain: &IDXGISwapChain3) -> bool {
    let (Some(info), Ok(sc4)) = (display_info(), swap_chain.cast::<IDXGISwapChain4>()) else { return false };
    let m = metadata_with_primaries(info, active_metadata_primaries());
    // SAFETY: our live swap chain; the struct's own bytes (plain integers).
    let set = unsafe {
        let bytes = std::slice::from_raw_parts(std::ptr::from_ref(&m).cast::<u8>(), std::mem::size_of_val(&m));
        sc4.SetHDRMetaData(DXGI_HDR_METADATA_TYPE_HDR10, Some(bytes))
    };
    if let Err(e) = &set {
        tracing::debug!(error = %e, "swap chain: HDR10 metadata not set");
    }
    set.is_ok()
}

fn parse_peak_auto_env(value: Option<&str>) -> Option<bool> {
    match value?.trim().to_ascii_lowercase().as_str() {
        "1" | "on" | "true" | "yes" => Some(true),
        "0" | "off" | "false" | "no" => Some(false),
        _ => None,
    }
}

fn env_peak_override(peak_auto: Option<&str>, peak_nits: Option<&str>) -> Option<f32> {
    if parse_peak_auto_env(peak_auto) == Some(true) {
        None
    } else {
        parse_peak_env(peak_nits)
    }
}

fn parse_peak_env(value: Option<&str>) -> Option<f32> {
    value
        .and_then(|v| v.trim().parse::<f32>().ok())
        .filter(|n| n.is_finite() && *n > 0.0)
        .map(|n| n.clamp(48.0, 10_000.0))
}

fn resolve_peak_override(
    runtime_raw: u32,
    peak_nits_env: Option<f32>,
    max_nits_env: Option<f32>,
) -> Option<f32> {
    if runtime_raw == PEAK_NITS_AUTO {
        return max_nits_env;
    }
    if runtime_raw != 0 {
        return Some(f32::from_bits(runtime_raw));
    }
    peak_nits_env.or(max_nits_env)
}

fn apply_peak_override(raw: [f32; 3], override_max: Option<f32>) -> [f32; 3] {
    let [min, mut max, mut max_full] = raw;
    if let Some(m) = override_max {
        max = m;
        max_full = max_full.min(m);
    }
    [min, max, max_full]
}

/// SMPTE ST 2084's constants, written as the standard writes them.
const PQ_M1: f64 = 2610.0 / 16384.0;
const PQ_M2: f64 = 2523.0 / 4096.0 * 128.0;
const PQ_C1: f64 = 3424.0 / 4096.0;
const PQ_C2: f64 = 2413.0 / 4096.0 * 32.0;
const PQ_C3: f64 = 2392.0 / 4096.0 * 32.0;

/// Linear BT.709 to linear BT.2020 (rows applied to a column r, g, b); the
/// planes shader carries the same seven digits.
const P709_TO_P2020: [[f64; 3]; 3] = [
    [0.6274039, 0.3292830, 0.0433131],
    [0.0690973, 0.9195404, 0.0113623],
    [0.0163914, 0.0880133, 0.8955953],
];

/// SMPTE ST 2084 inverse EOTF: nits (0 to 10000) to the 0 to 1 PQ signal.
pub(crate) fn pq_encode(nits: f64) -> f64 {
    let y = if nits.is_finite() { nits.clamp(0.0, 10000.0) / 10000.0 } else { 0.0 };
    let p = y.powf(PQ_M1);
    ((PQ_C1 + PQ_C2 * p) / (1.0 + PQ_C3 * p)).powf(PQ_M2)
}

/// An SDR colour (8-bit, gamma 2.2, BT.709) as an R10G10B10A2 word on an
/// HDR10 output: BT.2020 in PQ, its white at `white` nits. Our F10/F3
/// panels written as plain 10-bit codes showed white at 10,000 nits.
pub(crate) fn pq_word([r, g, b]: [u8; 3], white: f32) -> u32 {
    let lin = [r, g, b].map(|c| (f64::from(c) / 255.0).powf(2.2));
    let code = |row: &[f64; 3]| {
        let l = row[0] * lin[0] + row[1] * lin[1] + row[2] * lin[2];
        (pq_encode(l * f64::from(white)) * 1023.0).round() as u32
    };
    let [cr, cg, cb] = P709_TO_P2020.each_ref().map(code);
    cr | cg << 10 | cb << 20 | 3 << 30
}

/// Standard D65-balanced target gamut RGB-to-XYZ matrices (row-major).
pub const GAMUT_DCI_P3: [f32; 9] = [
    0.4865709486, 0.2656676932, 0.1982172852,
    0.2289745641, 0.6917385218, 0.0792869141,
    0.0000000000, 0.0451133819, 1.0439443689,
];

pub const GAMUT_BT2020: [f32; 9] = [
    0.6369580483, 0.1446169036, 0.1688809752,
    0.2627002120, 0.6779980715, 0.0593017165,
    0.0000000000, 0.0280726930, 1.0609850577,
];

/// Standard chromaticity primaries `(x, y)` for HDR10 static metadata.
const PRIMARIES_BT2020: [[f64; 2]; 3] = [[0.708, 0.292], [0.170, 0.797], [0.131, 0.046]];
const PRIMARIES_DCI_P3: [[f64; 2]; 3] = [[0.680, 0.320], [0.265, 0.690], [0.150, 0.060]];

fn clamp_xy_to_bt2020(xy: [f32; 2]) -> [f64; 2] {
    let x = f64::from(xy[0]) / f64::from(xy[1]);
    let y = 1.0;
    let z = (1.0 - f64::from(xy[0]) - f64::from(xy[1])) / f64::from(xy[1]);
    let cr = (1.7166511880 * x - 0.3556707838 * y - 0.2533662814 * z).max(0.0);
    let cg = (-0.6666843518 * x + 1.6164812366 * y + 0.0157685458 * z).max(0.0);
    let cb = (0.0176398574 * x - 0.0427706133 * y + 0.9421031212 * z).max(0.0);
    let cx = 0.6369580483 * cr + 0.1446169036 * cg + 0.1688809752 * cb;
    let cy = 0.2627002120 * cr + 0.6779980715 * cg + 0.0593017165 * cb;
    let cz = 0.0280726930 * cg + 1.0609850577 * cb;
    let sum = cx + cy + cz;
    [cx / sum, cy / sum]
}

fn validate_and_clamp_edid_primaries(
    r: [f32; 2],
    g: [f32; 2],
    b: [f32; 2],
) -> Option<[[f64; 2]; 3]> {
    let is_valid_xy = |xy: [f32; 2]| {
        xy[0].is_finite()
            && xy[1].is_finite()
            && xy[0] > 0.0
            && xy[0] < 1.0
            && xy[1] > 0.0
            && xy[1] < 1.0
            && (xy[0] + xy[1]) <= 1.0
    };
    if !is_valid_xy(r)
        || !is_valid_xy(g)
        || !is_valid_xy(b)
        || r[0] <= 0.5
        || r[1] <= 0.2
        || g[1] <= 0.5
        || b[0] >= 0.25
        || b[1] <= 0.01
        || b[1] >= 0.2
    {
        return None;
    }
    let area = 0.5 * ((g[0] - r[0]) * (b[1] - r[1]) - (b[0] - r[0]) * (g[1] - r[1])).abs();
    if area <= 0.05 {
        return None;
    }
    Some([clamp_xy_to_bt2020(r), clamp_xy_to_bt2020(g), clamp_xy_to_bt2020(b)])
}

/// Computes a D65-balanced target RGB-to-XYZ matrix from EDID display primaries,
/// clamping each primary into the BT.2020 triangle so Auto (EDID) never produces
/// out-of-gamut output values. Returns `None` if the primaries are invalid or degenerate.
pub fn detect_edid_gamut_from_primaries(r: [f32; 2], g: [f32; 2], b: [f32; 2]) -> Option<[f32; 9]> {
    let [rc, gc, bc] = validate_and_clamp_edid_primaries(r, g, b)?;

    let primaries: [f64; 9] = [
        rc[0] / rc[1],
        gc[0] / gc[1],
        bc[0] / bc[1],
        1.0,
        1.0,
        1.0,
        (1.0 - rc[0] - rc[1]) / rc[1],
        (1.0 - gc[0] - gc[1]) / gc[1],
        (1.0 - bc[0] - bc[1]) / bc[1],
    ];
    let (xr, xg, xb) = (primaries[0], primaries[1], primaries[2]);
    let (zr, zg, zb) = (primaries[6], primaries[7], primaries[8]);
    let c00 = zb - zg;
    let c01 = zr - zb;
    let c02 = zg - zr;
    let c10 = xb * zg - xg * zb;
    let c11 = xr * zb - xb * zr;
    let c12 = xg * zr - xr * zg;
    let c20 = xg - xb;
    let c21 = xb - xr;
    let c22 = xr - xg;
    let det = xr * c00 + xg * c01 + xb * c02;
    let inv_det = if det != 0.0 { 1.0 / det } else { 0.0 };
    const D65_XYZ: [f64; 3] = [0.9504559271, 1.0000000001, 1.0890577507];
    let scale = [
        (c00 * D65_XYZ[0] + c10 * D65_XYZ[1] + c20 * D65_XYZ[2]) * inv_det,
        (c01 * D65_XYZ[0] + c11 * D65_XYZ[1] + c21 * D65_XYZ[2]) * inv_det,
        (c02 * D65_XYZ[0] + c12 * D65_XYZ[1] + c22 * D65_XYZ[2]) * inv_det,
    ];
    let mut out = [0.0f32; 9];
    for row in 0..3 {
        for col in 0..3 {
            let idx = row * 3 + col;
            out[idx] = (primaries[idx] * scale[col]) as f32;
        }
    }
    Some(out)
}

/// Send+Sync snapshot of the active display's `DXGI_OUTPUT_DESC1` fields plus
/// precomputed EDID gamut matrix and clamped metadata primaries.
#[derive(Clone, Copy, PartialEq)]
struct OutputSummary {
    device_name: [u16; 32],
    color_space: i32,
    min_luminance: f32,
    max_luminance: f32,
    max_full_frame_luminance: f32,
    red_primary: [f32; 2],
    green_primary: [f32; 2],
    blue_primary: [f32; 2],
}

#[derive(Clone, Copy)]
struct OutputSnapshot {
    summary: OutputSummary,
    edid_gamut_to_xyz: [f32; 9],
    clamped_primaries: Option<[[f64; 2]; 3]>,
}

impl OutputSnapshot {
    fn from_desc(d: &DXGI_OUTPUT_DESC1) -> Self {
        let summary = OutputSummary {
            device_name: d.DeviceName,
            color_space: d.ColorSpace.0,
            min_luminance: d.MinLuminance,
            max_luminance: d.MaxLuminance,
            max_full_frame_luminance: d.MaxFullFrameLuminance,
            red_primary: d.RedPrimary,
            green_primary: d.GreenPrimary,
            blue_primary: d.BluePrimary,
        };
        let clamped_primaries =
            validate_and_clamp_edid_primaries(d.RedPrimary, d.GreenPrimary, d.BluePrimary);
        let edid_gamut_to_xyz =
            detect_edid_gamut_from_primaries(d.RedPrimary, d.GreenPrimary, d.BluePrimary)
                .unwrap_or(GAMUT_BT2020);
        Self { summary, edid_gamut_to_xyz, clamped_primaries }
    }
}

static ACTIVE_OUTPUT: RwLock<Option<Option<OutputSnapshot>>> = RwLock::new(None);

fn active_output_snapshot() -> Option<OutputSnapshot> {
    if let Ok(guard) = ACTIVE_OUTPUT.read()
        && let Some(cached) = *guard
    {
        return cached;
    }
    let probed = output_desc().map(|d| {
        let snap = OutputSnapshot::from_desc(&d);
        tracing::info!(
            color_space = snap.summary.color_space,
            min_nits = snap.summary.min_luminance,
            max_nits = snap.summary.max_luminance,
            max_full_nits = snap.summary.max_full_frame_luminance,
            red = ?snap.summary.red_primary,
            green = ?snap.summary.green_primary,
            blue = ?snap.summary.blue_primary,
            edid_gamut_valid = snap.clamped_primaries.is_some(),
            "HDR display output queried via DXGI"
        );
        snap
    });
    if let Ok(mut guard) = ACTIVE_OUTPUT.write() {
        *guard = Some(probed);
    }
    probed
}

/// Refreshes the cached display snapshot from the swap chain's actual containing
/// DXGI output (`IDXGISwapChain::GetContainingOutput`), updating peak nits, EDID
/// primaries, and metadata when the window moves to another monitor or Windows
/// HDR Calibration changes.
pub(crate) fn refresh_output(swap_chain: &IDXGISwapChain3) {
    let desc = unsafe {
        swap_chain
            .GetContainingOutput()
            .ok()
            .and_then(|o| o.cast::<IDXGIOutput6>().ok())
            .and_then(|o6| o6.GetDesc1().ok())
    };
    let Some(d) = desc else { return };
    let next = OutputSnapshot::from_desc(&d);
    let changed = {
        let Ok(mut guard) = ACTIVE_OUTPUT.write() else { return };
        let prev = guard.flatten().map(|s| s.summary);
        let changed = prev != Some(next.summary);
        *guard = Some(Some(next));
        changed
    };
    if changed {
        METADATA_GENERATION.fetch_add(1, Ordering::Relaxed);
        tracing::info!(
            color_space = next.summary.color_space,
            min_nits = next.summary.min_luminance,
            max_nits = next.summary.max_luminance,
            max_full_nits = next.summary.max_full_frame_luminance,
            red = ?next.summary.red_primary,
            green = ?next.summary.green_primary,
            blue = ?next.summary.blue_primary,
            edid_gamut_valid = next.clamped_primaries.is_some(),
            "HDR containing display output updated"
        );
    }
}

fn is_hdr_color_space(color_space: i32) -> bool {
    color_space == DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020.0
}

fn edid_peak_from_summary(d: &OutputSummary) -> Option<f32> {
    (is_hdr_color_space(d.color_space)
        && d.max_luminance.is_finite()
        && d.max_luminance > 100.0
        && d.max_luminance <= 10000.0)
        .then_some(d.max_luminance)
}

fn edid_primaries_from_snapshot(snap: &OutputSnapshot) -> Option<[[f32; 2]; 3]> {
    if !is_hdr_color_space(snap.summary.color_space) {
        return None;
    }
    snap.clamped_primaries?;
    Some([snap.summary.red_primary, snap.summary.green_primary, snap.summary.blue_primary])
}

fn edid_gamut_from_snapshot(snap: &OutputSnapshot) -> [f32; 9] {
    if is_hdr_color_space(snap.summary.color_space) {
        snap.edid_gamut_to_xyz
    } else {
        GAMUT_BT2020
    }
}

/// Raw EDID peak luminance in nits from the active HDR DXGI output, unaffected by manual overrides.
pub fn edid_peak_nits() -> Option<f32> {
    if !hdr_enabled() {
        return None;
    }
    edid_peak_from_summary(&active_output_snapshot()?.summary)
}

/// Raw EDID chromaticity primaries `[red, green, blue]` as `(x, y)` pairs from the active
/// HDR DXGI output, or `None` when HDR is off or the display reports invalid primaries.
pub fn edid_primaries() -> Option<[[f32; 2]; 3]> {
    if !hdr_enabled() {
        return None;
    }
    edid_primaries_from_snapshot(&active_output_snapshot()?)
}

/// D65-balanced target RGB-to-XYZ matrix derived from the active HDR display's EDID
/// primaries (clamped to BT.2020). Falls back to [`GAMUT_BT2020`] when HDR is off or
/// the display reports invalid/degenerate primaries.
pub fn edid_gamut_to_xyz() -> [f32; 9] {
    if !hdr_enabled() {
        return GAMUT_BT2020;
    }
    active_output_snapshot().map_or(GAMUT_BT2020, |s| edid_gamut_from_snapshot(&s))
}

fn active_metadata_primaries() -> [[f64; 2]; 3] {
    match GAMUT_TARGET_META.load(Ordering::Relaxed) {
        1 => PRIMARIES_DCI_P3,
        2 => PRIMARIES_BT2020,
        _ => active_output_snapshot()
            .and_then(|s| is_hdr_color_space(s.summary.color_space).then_some(s.clamped_primaries).flatten())
            .unwrap_or(PRIMARIES_BT2020),
    }
}

fn output_device_name(d: &DXGI_OUTPUT_DESC1) -> String {
    let end = d.DeviceName.iter().position(|&c| c == 0).unwrap_or(d.DeviceName.len());
    String::from_utf16_lossy(&d.DeviceName[..end])
}

/// The initial display to go by before a swap chain exists: honors `LARP_MONITOR`
/// when set to a matching device name, else the first output in HDR, else the first.
fn output_desc() -> Option<DXGI_OUTPUT_DESC1> {
    let mut all = Vec::new();
    // SAFETY: DXGI calls on interfaces we own.
    unsafe {
        let factory: IDXGIFactory1 = CreateDXGIFactory1().ok()?;
        for a in 0.. {
            let Ok(adapter) = factory.EnumAdapters1(a) else { break };
            for o in 0.. {
                let Ok(output) = adapter.EnumOutputs(o) else { break };
                all.extend(output.cast::<IDXGIOutput6>().ok().and_then(|o6| o6.GetDesc1().ok()));
            }
        }
    }
    if let Ok(wanted) = std::env::var("LARP_MONITOR") {
        let wanted = wanted.trim();
        if !wanted.is_empty() && !wanted.eq_ignore_ascii_case("primary") {
            if let Some(d) = all.iter().find(|d| output_device_name(d).eq_ignore_ascii_case(wanted)) {
                return Some(*d);
            }
        }
    }
    let picked = pick_output(&all, |d| d.ColorSpace == DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020)?;
    Some(all[picked])
}

/// Which of the displays to go by: the first in HDR, else the first.
fn pick_output<T>(all: &[T], hdr: impl Fn(&T) -> bool) -> Option<usize> {
    all.iter().position(hdr).or((!all.is_empty()).then_some(0))
}

/// HDR10 static metadata for the swap chain with BT.2020 primaries, D65, and
/// the display's peak as the content's.
#[cfg_attr(not(test), allow(dead_code))]
fn metadata(info: [f32; 3]) -> DXGI_HDR_METADATA_HDR10 {
    metadata_with_primaries(info, PRIMARIES_BT2020)
}

/// HDR10 static metadata for the swap chain using the active mastering gamut
/// primaries (`PRIMARIES_BT2020`, `PRIMARIES_DCI_P3`, or clamped EDID primaries).
fn metadata_with_primaries([min, max, max_full]: [f32; 3], primaries: [[f64; 2]; 3]) -> DXGI_HDR_METADATA_HDR10 {
    // Chromaticities in units of 0.00002.
    let xy = |[x, y]: [f64; 2]| [(x * 50000.0).round() as u16, (y * 50000.0).round() as u16];
    let nits = |n: f32| n.clamp(0.0, 10000.0).round() as u16;
    DXGI_HDR_METADATA_HDR10 {
        RedPrimary: xy(primaries[0]),
        GreenPrimary: xy(primaries[1]),
        BluePrimary: xy(primaries[2]),
        WhitePoint: xy([0.3127, 0.3290]),
        MaxMasteringLuminance: max.clamp(0.0, 10000.0).round() as u32,
        // In units of 0.0001 nits.
        MinMasteringLuminance: (min.clamp(0.0, 1.0) * 10000.0).round() as u32,
        MaxContentLightLevel: nits(max),
        MaxFrameAverageLightLevel: nits(max_full),
    }
}

/// Host display HDR luminance `[min, max, max_full_frame]` in nits when
/// `LARP_HDR=1` and the active Windows display is in HDR mode.
///
/// Follows the live swap chain's containing DXGI output while dynamically honoring
/// [`set_peak_nits`] (e.g. `lmb.toml` `hdr_peak_nits`), `LARP_HDR_PEAK_NITS`, and
/// `LARP_HDR_MAX_NITS`.
pub fn display_info() -> Option<[f32; 3]> {
    static ENV_PEAKS: OnceLock<(Option<f32>, Option<f32>)> = OnceLock::new();
    if !hdr_enabled() {
        return None;
    }
    let d = active_output_snapshot()?.summary;
    if d.color_space != DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020.0 {
        static WARNED_SDR: AtomicBool = AtomicBool::new(false);
        if !WARNED_SDR.swap(true, Ordering::Relaxed) {
            tracing::warn!(
                color_space = d.color_space,
                "HDR: Windows display is not in HDR mode; falling back to SDR"
            );
        }
        return None;
    }
    let min = if d.min_luminance > 0.0 && d.min_luminance.is_finite() {
        d.min_luminance
    } else {
        0.001
    };
    let max = if d.max_luminance > 100.0 && d.max_luminance.is_finite() {
        d.max_luminance
    } else {
        1000.0
    };
    let max_full = if d.max_full_frame_luminance > 100.0 && d.max_full_frame_luminance.is_finite() {
        d.max_full_frame_luminance
    } else {
        max
    };
    let raw = [min, max, max_full];
    let &(peak_env, max_env) = ENV_PEAKS.get_or_init(|| {
        (
            env_peak_override(
                std::env::var("LARP_HDR_PEAK_AUTO").ok().as_deref(),
                std::env::var("LARP_HDR_PEAK_NITS").ok().as_deref(),
            ),
            parse_peak_env(std::env::var("LARP_HDR_MAX_NITS").ok().as_deref()),
        )
    });
    let override_max = resolve_peak_override(PEAK_NITS_SET.load(Ordering::Relaxed), peak_env, max_env);
    Some(apply_peak_override(raw, override_max))
}

/// Configures the swap chain color space for HDR10 when `LARP_HDR=1` is active
/// and the back buffer is 10-bit (`DXGI_FORMAT_R10G10B10A2_UNORM`).
pub(crate) fn apply_swap_chain(swap_chain: &IDXGISwapChain3, format: DXGI_FORMAT) {
    if hdr_enabled() {
        refresh_output(swap_chain);
    }
    let want_hdr = display_info().is_some() && format == DXGI_FORMAT_R10G10B10A2_UNORM;
    let cs = if want_hdr {
        DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020
    } else {
        DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709
    };
    let ok = unsafe { swap_chain.SetColorSpace1(cs) }.is_ok();
    HDR_ACTIVE.store(want_hdr && ok, Ordering::Relaxed);
    SWAP_CHAIN_CONFIGURED.store(true, Ordering::Relaxed);
    if want_hdr {
        if ok {
            let generation = METADATA_GENERATION.load(Ordering::Relaxed);
            set_metadata(swap_chain);
            METADATA_APPLIED.store(generation, Ordering::Relaxed);
            tracing::info!(paper_white = paper_white(), "swap chain: HDR10 (DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020) active");
        } else {
            tracing::warn!("swap chain: SetColorSpace1(HDR10) failed; presenting SDR");
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn pq_ends_and_order() {
        assert!(pq_encode(0.0) < 1e-5);
        assert!((pq_encode(10000.0) - 1.0).abs() < 1e-9);
        let mut last = -1.0;
        for n in [0.0, 0.1, 1.0, 80.0, 203.0, 1000.0, 4000.0, 10000.0] {
            let v = pq_encode(n);
            assert!(v > last);
            last = v;
        }
        assert_eq!(pq_encode(f64::NAN), pq_encode(0.0));
        assert_eq!(pq_encode(20000.0), pq_encode(10000.0));
    }

    /// SMPTE ST 2084, table values: nits and the 10-bit full range code.
    #[test]
    fn pq_matches_st_2084() {
        for (nits, code) in [(80.0, 497), (100.0, 520), (203.0, 594), (400.0, 668), (1000.0, 769), (10000.0, 1023)] {
            assert_eq!((pq_encode(nits) * 1023.0).round() as u32, code, "{nits} nits");
        }
        assert!((pq_encode(100.0) - 0.508078).abs() < 2e-6);
        assert!((pq_encode(1000.0) - 0.751827).abs() < 2e-6);
    }

    #[test]
    fn panel_white_is_paper_white_and_black_is_black() {
        let white = pq_word([255, 255, 255], 203.0);
        assert_eq!(white >> 30, 3);
        for channel in [white & 1023, (white >> 10) & 1023, (white >> 20) & 1023] {
            assert_eq!(channel, 594);
        }
        assert_eq!(pq_word([0, 0, 0], 203.0), 3 << 30);
        // Pure BT.709 red stays inside BT.2020: green and blue get a little.
        let red = pq_word([255, 0, 0], 150.0);
        assert!(red & 1023 > (red >> 10) & 1023 && (red >> 10) & 1023 > (red >> 20) & 1023);
    }

    #[test]
    fn the_matrix_keeps_white_white() {
        for row in P709_TO_P2020 {
            assert!((row.iter().sum::<f64>() - 1.0).abs() < 1e-6);
        }
    }

    #[test]
    fn an_hdr_display_is_picked_before_the_first() {
        assert_eq!(pick_output(&[false, true, true], |&h| h), Some(1));
        assert_eq!(pick_output(&[false, false], |&h| h), Some(0));
        assert_eq!(pick_output::<bool>(&[], |&h| h), None);
    }

    #[test]
    fn metadata_is_bt2020_d65_at_the_display_peak() {
        let m = metadata([0.005, 1000.0, 600.0]);
        assert_eq!(m.RedPrimary, [35400, 14600]);
        assert_eq!(m.WhitePoint, [15635, 16450]);
        assert_eq!((m.MaxMasteringLuminance, m.MinMasteringLuminance), (1000, 50));
        assert_eq!((m.MaxContentLightLevel, m.MaxFrameAverageLightLevel), (1000, 600));
    }

    #[test]
    fn output_tonemap_join_and_vignette_follow_the_launch_settings() {
        let sdr = settings_from(None, None, Some("1"), Some("0"), None, None);
        assert!(!sdr.output && !sdr.tonemap && !sdr.join && sdr.vignette_off);
        let hdr = settings_from(Some(" 1 "), None, None, None, None, None);
        assert!(hdr.output && hdr.tonemap && hdr.join && !hdr.vignette_off);
        let legacy = settings_from(Some("1"), Some("photopic_drt"), Some("0"), None, None, Some("0.0"));
        assert!(legacy.output && legacy.tonemap && !legacy.join && !legacy.vignette_off);
        let native = settings_from(Some("1"), Some(" OFF "), Some("1"), None, Some("1"), None);
        assert!(native.output && native.tonemap && native.join && native.vignette_off);
        let explicit = settings_from(None, None, None, Some("1"), Some("1"), Some("0"));
        assert!(!explicit.vignette_off);
        for off in ["0", "off", "OFF", " false ", "no"] {
            assert!(settings_from(None, None, None, Some(off), None, None).vignette_off, "LARP_VIGNETTE={off}");
        }
        for on in ["1", "on", "ON", "true", "yes"] {
            assert!(!settings_from(None, None, None, Some(on), Some("1"), Some("0")).vignette_off, "LARP_VIGNETTE={on}");
            assert!(settings_from(None, None, None, None, Some(on), None).vignette_off, "LARP_NO_VIGNETTE={on}");
        }
    }

    #[test]
    fn the_vignette_hook_is_live_by_default_with_an_explicit_opt_out() {
        let armed = |settings: Settings, runtime: Option<&str>| {
            let vignette_hook = vignette_hook(settings.vignette_off, runtime);
            let settings = Settings { vignette_hook, ..settings };
            (settings.vignette_hook, vignette_switchable(&settings))
        };
        let sdr = || settings_from(None, None, None, None, None, None);
        let sdr_off = || settings_from(None, None, None, Some("0"), None, None);
        let hdr_native = || settings_from(Some("1"), Some("off"), None, None, None, None);
        let hdr_native_off = || settings_from(Some("1"), Some("off"), None, Some("off"), None, None);
        let hdr_join = || settings_from(Some("1"), None, None, None, None, None);
        let hdr_legacy = || settings_from(Some("1"), None, Some("0"), None, None, None);

        assert_eq!(armed(sdr(), None), (true, true));
        assert_eq!(armed(hdr_native(), None), (true, true));
        assert_eq!(armed(hdr_legacy(), None), (true, true));
        for unset in ["", "0", "off", "false", "no", "2"] {
            assert_eq!(armed(sdr(), Some(unset)), (false, false), "LARP_VIGNETTE_RUNTIME={unset}");
        }

        for on in ["1", " on ", "TRUE", "yes"] {
            let (sdr_start, native_start) = (sdr(), hdr_native());
            assert!(!sdr_start.vignette_off && !native_start.vignette_off);
            assert_eq!(armed(sdr_start, Some(on)), (true, true), "SDR, LARP_VIGNETTE_RUNTIME={on}");
            assert_eq!(armed(native_start, Some(on)), (true, true), "HDR tone mapping off, LARP_VIGNETTE_RUNTIME={on}");
            assert_eq!(armed(hdr_legacy(), Some(on)), (true, true));
        }

        assert_eq!(armed(sdr_off(), None), (true, true));
        assert_eq!(armed(hdr_native_off(), None), (true, true));
        assert_eq!(armed(sdr_off(), Some("0")), (true, true));

        assert_eq!(armed(hdr_join(), None), (true, true));
        assert_eq!(armed(hdr_join(), Some("1")), (true, true));
    }

    #[test]
    fn hdr_is_asked_for_by_1_with_spaces_around_it() {
        // `set LARP_HDR=1 && larp.exe ...` in cmd leaves `1 `.
        for v in ["1", "1 ", " 1", "\t1\r\n"] {
            assert!(asked_on(v), "{v:?} asks for HDR");
        }
        for v in ["", "0", " 0 ", "10", "on"] {
            assert!(!asked_on(v), "{v:?} does not");
        }
    }

    #[test]
    fn metadata_generation_advances_on_a_changed_peak_and_on_return_to_auto_only() {
        let (peak, generation, applied) = (AtomicU32::new(0), AtomicU64::new(0), AtomicU64::new(0));
        assert_eq!(pending_metadata(&generation, &applied), None);

        store_peak(&peak, &generation, peak_raw(None));
        assert_eq!(generation.load(Ordering::Relaxed), 0);

        store_peak(&peak, &generation, peak_raw(Some(600.0)));
        assert_eq!(generation.load(Ordering::Relaxed), 1);
        assert_eq!(pending_metadata(&generation, &applied), Some(1));
        applied.store(1, Ordering::Relaxed);
        assert_eq!(pending_metadata(&generation, &applied), None);

        store_peak(&peak, &generation, peak_raw(Some(600.0)));
        store_peak(&peak, &generation, peak_raw(Some(600.0)));
        assert_eq!(generation.load(Ordering::Relaxed), 1);
        assert_eq!(pending_metadata(&generation, &applied), None);

        store_peak(&peak, &generation, peak_raw(Some(1300.0)));
        assert_eq!(generation.load(Ordering::Relaxed), 2);
        assert_eq!(f32::from_bits(peak.load(Ordering::Relaxed)), 1300.0);

        store_peak(&peak, &generation, peak_raw(Some(0.0)));
        assert_eq!(peak.load(Ordering::Relaxed), PEAK_NITS_AUTO);
        assert_eq!(generation.load(Ordering::Relaxed), 3);
        store_peak(&peak, &generation, peak_raw(Some(0.0)));
        assert_eq!(generation.load(Ordering::Relaxed), 3);

        store_peak(&peak, &generation, peak_raw(None));
        assert_eq!(generation.load(Ordering::Relaxed), 4);
        assert_eq!(pending_metadata(&generation, &applied), Some(4));

        store_peak(&peak, &generation, peak_raw(Some(30.0)));
        store_peak(&peak, &generation, peak_raw(Some(48.0)));
        assert_eq!(generation.load(Ordering::Relaxed), 5);
    }

    #[test]
    fn peak_override_prefers_runtime_then_peak_nits_then_max_nits_over_edid() {
        let edid_600 = [0.001, 600.0, 400.0];
        // Unset runtime + unset env keeps EDID 600.
        assert_eq!(apply_peak_override(edid_600, resolve_peak_override(0, None, None)), [0.001, 600.0, 400.0]);
        // LARP_HDR_MAX_NITS overrides EDID.
        let max_only = resolve_peak_override(0, None, parse_peak_env(Some("1000")));
        assert_eq!(apply_peak_override(edid_600, max_only), [0.001, 1000.0, 400.0]);
        // LARP_HDR_PEAK_NITS takes precedence over LARP_HDR_MAX_NITS and overrides 600-nit EDID.
        let peak_wins = resolve_peak_override(0, parse_peak_env(Some("1300")), parse_peak_env(Some("1000")));
        assert_eq!(apply_peak_override(edid_600, peak_wins), [0.001, 1300.0, 400.0]);
        // Runtime override (from settings.ini hdr_peak_nits) overrides both env and EDID.
        let rt_wins = resolve_peak_override(1400.0f32.to_bits(), parse_peak_env(Some("1300")), parse_peak_env(Some("1000")));
        assert_eq!(apply_peak_override(edid_600, rt_wins), [0.001, 1400.0, 400.0]);
        // Explicit auto (PEAK_NITS_AUTO) ignores LARP_HDR_PEAK_NITS and falls back to LARP_HDR_MAX_NITS / EDID.
        assert_eq!(resolve_peak_override(PEAK_NITS_AUTO, parse_peak_env(Some("1300")), None), None);
        assert_eq!(resolve_peak_override(PEAK_NITS_AUTO, parse_peak_env(Some("1300")), parse_peak_env(Some("1000"))), Some(1000.0));
        // Clamping and zero/non-finite rejection.
        assert_eq!(parse_peak_env(Some("0")), None);
        assert_eq!(parse_peak_env(Some("-100")), None);
        assert_eq!(parse_peak_env(Some("NaN")), None);
        assert_eq!(apply_peak_override([0.001, 1000.0, 800.0], Some(400.0)), [0.001, 400.0, 400.0]);
        // LARP_HDR_PEAK_AUTO=1 suppresses LARP_HDR_PEAK_NITS on boot so EDID 400 nits is preserved.
        assert_eq!(env_peak_override(Some("1"), Some("1000")), None);
        assert_eq!(env_peak_override(Some("true"), Some("1000")), None);
        assert_eq!(env_peak_override(Some("0"), Some("1000")), Some(1000.0));
        assert_eq!(env_peak_override(None, Some("1000")), Some(1000.0));
        assert_eq!(
            apply_peak_override(
                [0.001, 400.0, 400.0],
                resolve_peak_override(0, env_peak_override(Some("1"), Some("1000")), None)
            ),
            [0.001, 400.0, 400.0]
        );
    }

    #[test]
    fn edid_gamut_detection_matches_standard_spaces_clamps_and_rejects_invalid() {
        let p3 = detect_edid_gamut_from_primaries([0.680, 0.320], [0.265, 0.690], [0.150, 0.060])
            .expect("valid DCI-P3 primaries");
        // Display P3 red [0.680, 0.320] sits slightly outside the BT.2020 R-G edge
        // (cb ≈ -0.0053), so clamping to BT.2020 shifts M[0] by ~2.4e-4 and M[6]/M[8] by ~1.3e-3.
        for (got, want) in p3.iter().zip(GAMUT_DCI_P3.iter()) {
            assert!((got - want).abs() < 2e-3, "DCI-P3 mismatch: got {got}, want {want}");
        }

        let bt2020 = detect_edid_gamut_from_primaries([0.708, 0.292], [0.170, 0.797], [0.131, 0.046])
            .expect("valid BT.2020 primaries");
        for (got, want) in bt2020.iter().zip(GAMUT_BT2020.iter()) {
            assert!((got - want).abs() < 1e-4, "BT.2020 mismatch: got {got}, want {want}");
        }

        // Wider-than-BT.2020 primaries clamp cleanly and keep D65 white balanced.
        let wide = detect_edid_gamut_from_primaries([0.730, 0.265], [0.120, 0.850], [0.100, 0.020])
            .expect("wide primaries clamp to BT.2020");
        let wx = wide[0] + wide[1] + wide[2];
        let wy = wide[3] + wide[4] + wide[5];
        let wz = wide[6] + wide[7] + wide[8];
        assert!((wx - 0.9504559).abs() < 1e-4, "wx={wx}");
        assert!((wy - 1.0).abs() < 1e-4, "wy={wy}");
        assert!((wz - 1.0890578).abs() < 1e-4, "wz={wz}");

        // Invalid, degenerate, and NaN primaries return None.
        assert_eq!(detect_edid_gamut_from_primaries([f32::NAN, 0.3], [0.26, 0.69], [0.15, 0.06]), None);
        assert_eq!(detect_edid_gamut_from_primaries([0.4, 0.3], [0.26, 0.69], [0.15, 0.06]), None);
        assert_eq!(detect_edid_gamut_from_primaries([0.68, 0.32], [0.68, 0.32], [0.15, 0.06]), None);
        assert_eq!(detect_edid_gamut_from_primaries([0.7, 0.4], [0.26, 0.69], [0.15, 0.06]), None);
    }

    #[test]
    fn metadata_tracks_active_gamut_target_primaries() {
        let p3 = metadata_with_primaries([0.001, 1000.0, 500.0], PRIMARIES_DCI_P3);
        assert_eq!(p3.RedPrimary, [34000, 16000]);
        assert_eq!(p3.GreenPrimary, [13250, 34500]);
        assert_eq!(p3.BluePrimary, [7500, 3000]);

        let clamped = validate_and_clamp_edid_primaries([0.69, 0.31], [0.24, 0.72], [0.14, 0.05])
            .expect("valid EDID primaries");
        let edid_meta = metadata_with_primaries([0.001, 1200.0, 600.0], clamped);
        assert_eq!(edid_meta.MaxMasteringLuminance, 1200);
        assert_eq!(edid_meta.MaxContentLightLevel, 1200);
        assert_eq!(edid_meta.MaxFrameAverageLightLevel, 600);
        assert!(edid_meta.RedPrimary[0] > 30000 && edid_meta.RedPrimary[0] <= 35400);
    }

    #[test]
    fn edid_helpers_require_hdr_color_space_and_valid_peak() {
        let make = |color_space: i32, max_luminance: f32| {
            let summary = OutputSummary {
                device_name: [0; 32],
                color_space,
                min_luminance: 0.001,
                max_luminance,
                max_full_frame_luminance: max_luminance,
                red_primary: [0.680, 0.320],
                green_primary: [0.265, 0.690],
                blue_primary: [0.150, 0.060],
            };
            let clamped_primaries =
                validate_and_clamp_edid_primaries(summary.red_primary, summary.green_primary, summary.blue_primary);
            let edid_gamut_to_xyz =
                detect_edid_gamut_from_primaries(summary.red_primary, summary.green_primary, summary.blue_primary)
                    .unwrap_or(GAMUT_BT2020);
            OutputSnapshot { summary, edid_gamut_to_xyz, clamped_primaries }
        };
        let sdr = make(DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709.0, 400.0);
        assert_eq!(edid_peak_from_summary(&sdr.summary), None);
        assert_eq!(edid_primaries_from_snapshot(&sdr), None);
        assert_eq!(edid_gamut_from_snapshot(&sdr), GAMUT_BT2020);

        let hdr_low = make(DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020.0, 80.0);
        assert_eq!(edid_peak_from_summary(&hdr_low.summary), None);
        assert!(edid_primaries_from_snapshot(&hdr_low).is_some());

        let hdr_absurd = make(DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020.0, 65535.0);
        assert_eq!(edid_peak_from_summary(&hdr_absurd.summary), None);

        let hdr_ok = make(DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020.0, 1000.0);
        assert_eq!(edid_peak_from_summary(&hdr_ok.summary), Some(1000.0));
        assert!(edid_primaries_from_snapshot(&hdr_ok).is_some());
        assert_ne!(edid_gamut_from_snapshot(&hdr_ok), GAMUT_BT2020);
    }
}
