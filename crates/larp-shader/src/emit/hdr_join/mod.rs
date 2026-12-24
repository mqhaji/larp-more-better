//! Runtime hooks for composite grading, vignette strength, footage blends and the output shoulder.

mod footage;
mod code;
mod composite;
mod passes;
mod sdr_effects;

use code::{Code, descriptor, find_cb_load, logged, scalar, unique};
use composite::{find, find_bilateral_effects, find_bilateral_vignette, find_blit, find_composite_effects, find_tint, find_vignette};
use footage::find_footage;
use passes::{find_calibration, find_lut_baker, find_screenshot, find_ui_blit, find_ui_blur};
use sdr_effects::{find_composite_sdr_effects, find_late_composite_sdr_effects};

use crate::gfx10::{Fields, NULL, Operand};
use crate::ir::{Inst, Program, Reg, Value};
use std::sync::OnceLock;

pub const PROGRAMS: &[u64] = &[
    0x7c64_9c42_2f62_08e4,
    0x0416_2eae_d327_d750,
    0x0d51_6ef9_c316_e80e,
    0x21da_915f_3071_c7a5,
    0x31d2_5b75_128c_30a0,
    0x5970_ee6d_bc47_ec61,
    0x6318_f669_e4f1_7d65,
    0x7a5b_7c59_1df6_8abf,
    0x7e42_3c68_e634_6a24,
    0xbe9c_4e35_19c1_360a,
    0xbfd6_18d6_a92d_6fbd,
    0xedc1_d860_ca8c_db6f,
];

pub const BLITS: &[u64] = &[0x76cf_2130_6691_cd0c, 0x6c94_8c6e_5643_0fb7];

/// The 64^3 `TonemapOnly` QuasiLog compute LUT builders:
/// `CS_BakeACESWithGamutCompressTonemapOnlyLUT_QuasiLogShaper` and
/// `CS_BakeCESTonemapOnlyLUT_QuasiLogShaper`.
pub const LUT_BAKERS: &[u64] = &[0x9cf3_5ba0_2ea5_89f6, 0x56a4_ccd7_485c_a6c1];

/// SDR UI blit to HDR backbuffer (`PS_BlitUISDRToBackbuffer`).
pub const UI_BLITS: &[u64] = &[0x6cf6_4d35_bc43_3830];

/// HDR calibration menu paper-white preview (`PS_BlitHDRPaperwhiteCalibration`).
pub const CALIBRATION: &[u64] = &[0xef40_c3ef_fec7_60ba];

/// HDR-to-SDR game screenshot blit (`PS_BlitHDRGameScreenshotToSRGB`).
pub const SCREENSHOTS: &[u64] = &[0x6cab_b2ec_53ed_114d];

/// UI blur copy passes (`PS_PassthroughCopyWithTonemapping`,
/// `PS_GaussianPyramidAnalysisWithTonemapping`).
pub const UI_BLURS: &[u64] = &[0xa253_0e1f_5fec_64a3, 0xb70b_f456_4303_b0ee];

/// Late composite pass (`PS_LateComposite`): vignette and film grain after menu blur.
pub const LATE_COMPOSITES: &[u64] = &[0x5b9e_e955_5f84_d178];

/// Local-exposure luminance bilateral grid compute shader (`CS_ComputeLuminanceBilateralGrid`).
pub const BILATERAL_GRIDS: &[u64] = &[0xfd46_5200_3220_8bed];

#[derive(Clone, Copy, Default)]
struct Settings {
    join: bool,
    vignette_off: bool,
}

static SETTINGS: OnceLock<Settings> = OnceLock::new();

/// The host supplies both options before it opens the shader cache.
pub fn set(join: bool, vignette_off: bool) {
    SETTINGS.get_or_init(|| Settings { join, vignette_off });
}

fn settings() -> Settings {
    SETTINGS.get().copied().unwrap_or_default()
}

pub fn on() -> bool {
    settings().join
}

pub fn active() -> bool {
    let s = settings();
    s.join || s.vignette_off
}

pub(super) fn footage_entry(hash: u64) -> Option<(u8, u8)> {
    footage::FOOTAGE
        .binary_search_by_key(&hash, |&(h, _, _)| h)
        .ok()
        .map(|i| (footage::FOOTAGE[i].1, footage::FOOTAGE[i].2))
}

pub fn joined(hash: u64) -> bool {
    matches!(cache_tag(hash), Some(41 | 42 | 44 | 45 | 46 | 47 | 48 | 49 | 51 | 53))
}

pub fn vignette_only(hash: u64) -> bool {
    matches!(cache_tag(hash), Some(43 | 50 | 52))
}

pub fn needs_layer_constants(hash: u64) -> bool {
    cache_tag(hash).is_some()
}

fn tag(hash: u64, settings: Settings) -> Option<u64> {
    if PROGRAMS.contains(&hash) {
        if settings.join {
            Some(41)
        } else if settings.vignette_off {
            Some(43)
        } else {
            None
        }
    } else if settings.join && BLITS.contains(&hash) {
        Some(42)
    } else if settings.join && LUT_BAKERS.contains(&hash) {
        Some(44)
    } else if settings.join && UI_BLITS.contains(&hash) {
        Some(45)
    } else if settings.join && CALIBRATION.contains(&hash) {
        Some(46)
    } else if settings.join && SCREENSHOTS.contains(&hash) {
        Some(47)
    } else if settings.join && UI_BLURS.contains(&hash) {
        Some(48)
    } else if LATE_COMPOSITES.contains(&hash) {
        if settings.join {
            Some(49)
        } else if settings.vignette_off {
            Some(50)
        } else {
            None
        }
    } else if BILATERAL_GRIDS.contains(&hash) {
        if settings.join {
            Some(51)
        } else if settings.vignette_off {
            Some(52)
        } else {
            None
        }
    } else if settings.join && footage_entry(hash).is_some() {
        Some(53)
    } else {
        None
    }
}

pub fn cache_tag(hash: u64) -> Option<u64> {
    tag(hash, settings())
}

/// True for cache tags whose lowering replays one or more `.ll` join IRs from
/// `shaders/hdr/` (composite, LUT baker, calibration, screenshot, UI blur,
/// late composite, and footage blends).
pub(super) fn uses_join_ir(tag: u64) -> bool {
    matches!(tag, 41 | 44 | 46 | 47 | 48 | 49 | 53)
}

type Place = (usize, usize);

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct LutBaker {
    pub params_site: Place,
    pub lut_site: Place,
    pub store_site: Place,
    pub gamut_compress: bool,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct UiBlit {
    pub scale: Place,
    pub reg: u8,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Calibration {
    pub params_site: Place,
    pub sample: Place,
    pub scene: [Value; 3],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Screenshot {
    pub sample: Place,
    pub frame: [Value; 3],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct UiBlur {
    pub export: Place,
    pub ap1: [Value; 3],
    pub gamma: Value,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct FilmGrain {
    /// `s_buffer_load_dwordx8 s[data..data+8], params, 0x70`.
    pub blend_load: Place,
    pub strength_reg: u8,
    pub compress_reg: u8,
    pub soft_light: Value,
    pub overlay: Value,
    pub sqrts: [(Place, u8, Value); 3],
    pub darks: [(Place, u8, Value, Value, Value); 3],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct SdrEffects {
    /// `use_luts` SGPR value (`s_buffer_load_dword` at 0x514 of params) in `PS_Composite*`.
    pub use_luts: Option<Value>,
    /// `s_buffer_load_dwordx8 s[data..data+8], params, 0x230` (vignette `white` at `data + 6`).
    pub vig_white: (Place, u8),
    /// Present on the 8 `*Noise` `PS_Composite*` variants and `PS_LateComposite`.
    pub film_grain: Option<FilmGrain>,
    /// In `PS_Composite*`: decode site right before the final `ComputeExposureLuminance`.
    pub composite_decode: Option<(Place, [Value; 3])>,
    /// In `PS_LateComposite`: encode site right after the 2D scene `image_sample`.
    pub late_encode: Option<(Place, [Value; 3])>,
    /// In `PS_LateComposite`: decode site at `exp mrt0`.
    pub late_export: Option<Place>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct DynamicGradient {
    /// Three final `(tmp * gh)` multiplies: `(place, dst_reg, scene, gv, gh)`.
    pub muls: [(Place, u8, Value, Value, Value); 3],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct LocalExposure {
    pub load: Place,
    /// SGPRs holding `[shadow_contrast, highlight_contrast, detail_contrast]`.
    pub regs: [u8; 3],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct CompositeEffects {
    pub dynamic_gradient: DynamicGradient,
    /// Clamped `v_fma_f32` producing `bloom_weight` and its destination VGPR.
    pub bloom_weight: (Place, u8),
    /// Pre-tonemap vignette `v_mul_legacy_f32` feeding bloom (separate from `find_tint`).
    pub bloom_vignette: Option<(Place, u8)>,
    /// `PS_Composite*` only: lens flare params load and intensity SGPR (`0x40.x`).
    pub lens_flare: Option<(Place, u8)>,
    /// `PS_Composite*` only: local exposure contrast load (`0x3c4.xyz` or `0x3c0.yzw`).
    pub local_exposure: Option<LocalExposure>,
    /// `PS_Composite*` only: clamped `v_fma_f32` producing `scotopic_weight`.
    pub scotopic_weight: Option<(Place, u8)>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Footage {
    pub tex_set: u8,
    pub mode: u8,
    /// `s_buffer_load_dwordx4 s[d..d+4], params, 0x190` in BB0 and `d` (`is_hdr` SGPR).
    pub mode_samplers: (Place, u8),
    /// First `s_buffer_load_dword s_, params, 0x1a8` (`reference_white`).
    pub white_load: Place,
    /// `tex_set == 0` only: `0x1b0` load + SGPR and the 3 gamma-2.2 `v_exp_f32` sites paired with pre-log src.
    pub gamma22: Option<((Place, u8), [(Place, u8, Value); 3])>,
    /// `tex_set == 4` only: last `v_mul_legacy_f32` place and `[R, G, B]` `(dst_vreg, pre_fg, post_fg)`.
    pub ictcp_scale: Option<(Place, [(u8, Value, Value); 3])>,
    /// `blend_alpha` SSA value from `v_cmpx_ge_f32 exec, 0, v_alpha` in BB0.
    pub blend_alpha: Value,
    /// Pre-Reinhard `fg` `[R, G, B]` SSA values after invert.
    pub fg_rgb: [Value; 3],
    /// Raw background `[R, G, B]` SSA values from `image_sample dmask:0x7`.
    pub bg_rgb: [Value; 3],
    /// `exp mrt0` site for non-entity-masked variants.
    pub export: Option<Place>,
    /// Entity-masked variant: `(first_cndmask_place, [blended_r, blended_g, blended_b])`.
    pub entity_mask: Option<(Place, [Value; 3])>,
}

#[derive(Clone, Copy, Default)]
pub(super) struct Sites {
    pub lut: Option<Site>,
    pub blit: Option<Blit>,
    pub lut_baker: Option<LutBaker>,
    pub ui_blit: Option<UiBlit>,
    pub calibration: Option<Calibration>,
    pub screenshot: Option<Screenshot>,
    pub ui_blur: Option<UiBlur>,
    pub sdr_effects: Option<SdrEffects>,
    pub composite_effects: Option<CompositeEffects>,
    pub footage: Option<Footage>,
    pub masks: [Option<(usize, usize, u8)>; 2],
    pub hdr_flag: Option<Place>,
    pub bloom: Option<Place>,
    pub finite_adds: Option<[Place; 3]>,
}


/// The blit's shoulder: the instruction (block, place) that makes the factor the picture is
/// scaled by, the register it writes, and the title's transfer mode (0 gamma, 1 sRGB, 2 scRGB,
/// 3 PQ).
///
/// The shape, as in 76cf21306691cd0c: `v_mul_legacy_f32 f, a, b` whose result the next three
/// instructions each multiply a channel by (`v_mul_legacy_f32 x, f, c`), and the mode the
/// first dword of `s_buffer_load_dwordx2 .., .., 0x000058`.
#[derive(Clone, Copy)]
pub(super) struct Blit {
    pub shoulder: Place,
    pub reg: u8,
    pub mode: Value,
    pub brightness: Option<[(Place, u8, Value); 3]>,
}

/// Where the join goes in a composite and what it is handed.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) struct Site {
    /// The LUT's sample (`image_sample_lz`, 3-D).
    pub sample: Place,
    /// The picture before the grade: red, green, blue.
    pub ungraded: [Value; 3],
    /// The three values scaled by 14 on the way to the LUT's coordinates.
    pub grade_log: [Value; 3],
    /// The coordinate's scale and offset.
    pub lut_scale: Value,
    pub lut_offset: Value,
    /// The composite's own read of its HDR flag (`s_buffer_load_dword`, byte 12 of the
    /// constants at table +0x500): block and place.
    pub hdr_flag: Option<Place>,
}

pub(super) fn finite_composite(hash: u64) -> bool {
    matches!(hash, 0x6318_f669_e4f1_7d65 | 0x7c64_9c42_2f62_08e4)
}

pub(super) fn sites(p: &Program, hash: u64) -> Sites {
    let tag = cache_tag(hash);
    let finite = finite_composite(hash);
    if tag.is_none() && !finite {
        return Sites::default();
    }

    let code = Code::new(p);
    let mut sites = Sites::default();
    if matches!(tag, Some(41 | 43)) {
        sites.masks = [
            logged(hash, find_vignette(&code)),
            logged(hash, find_tint(&code)),
        ];
    }
    if tag == Some(41) {
        sites.hdr_flag =
            find_cb_load(&code, 0x500, "s_buffer_load_dword", 12, None).map(|(site, _, _)| site);
        sites.composite_effects = logged(hash, find_composite_effects(&code));
    }
    if tag == Some(41) || finite {
        if let Some((mut lut, adds)) = logged(hash, find(&code)) {
            if finite {
                sites.finite_adds = Some(adds);
            }
            if tag == Some(41) {
                lut.hdr_flag = sites.hdr_flag;
                sites.lut = (lut.hdr_flag.is_some()).then_some(lut);
                if lut.hdr_flag.is_none() {
                    eprintln!("HDR-JOIN {hash:016x}: not joined: composite HDR flag is absent");
                }
            }
        }
    }
    if tag == Some(41) {
        sites.sdr_effects = logged(
            hash,
            find_composite_sdr_effects(&code, sites.lut.map(|s| s.sample)),
        );
    }
    if tag == Some(42) {
        sites.blit = logged(hash, find_blit(&code, hash));
    }
    if tag == Some(44) {
        sites.lut_baker = logged(hash, find_lut_baker(&code));
    }
    if tag == Some(45) {
        sites.ui_blit = logged(hash, find_ui_blit(&code));
    }
    if tag == Some(46) {
        sites.calibration = logged(hash, find_calibration(&code));
    }
    if tag == Some(47) {
        sites.screenshot = logged(hash, find_screenshot(&code));
    }
    if tag == Some(48) {
        sites.ui_blur = logged(hash, find_ui_blur(&code));
    }
    if matches!(tag, Some(49 | 50)) {
        sites.masks[0] = logged(hash, find_vignette(&code));
    }
    if tag == Some(49) {
        sites.sdr_effects = logged(hash, find_late_composite_sdr_effects(&code));
    }
    if matches!(tag, Some(51 | 52)) {
        sites.masks[0] = logged(hash, find_bilateral_vignette(&code));
    }
    if tag == Some(51) {
        sites.composite_effects = logged(hash, find_bilateral_effects(&code));
    }
    if tag == Some(53)
        && let Some((layout_flags, mode)) = footage_entry(hash)
    {
        sites.footage = logged(hash, find_footage(&code, layout_flags, mode));
    }
    if finite {
        sites.bloom = unique(code.insts().filter_map(|(b, i, inst, _)| {
            let Fields::Image {
                rsrc,
                dim: 1,
                dmask,
                ..
            } = inst.fields
            else {
                return None;
            };
            (inst.name() == "image_sample"
                && dmask & 7 == 7
                && descriptor(&code, inst, scalar(rsrc)?, 0x4e0).is_some())
            .then_some((b, i))
        }));
    }
    sites
}

/// What a joined program's cache key takes: all join function texts.
pub(super) fn digest() -> &'static [u8; 32] {
    static DIGEST: OnceLock<[u8; 32]> = OnceLock::new();
    DIGEST.get_or_init(|| {
        let mut h = blake3::Hasher::new();
        h.update(super::join::HDR.as_bytes());
        h.update(super::join::HDR_LUT.as_bytes());
        h.update(super::join::HDR_CALIBRATION.as_bytes());
        h.update(super::join::HDR_SCREENSHOT.as_bytes());
        h.update(super::join::HDR_BLUR.as_bytes());
        h.update(super::join::HDR_SDR_ENCODE.as_bytes());
        h.update(super::join::HDR_SDR_DECODE.as_bytes());
        h.update(super::join::HDR_FOOTAGE.as_bytes());
        h.update(super::join::HDR_FOOTAGE_ICTCP.as_bytes());
        *h.finalize().as_bytes()
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn footage_corpus_joins_reach_all_sites() {
        let Some(corpus) =
            std::env::var_os("LARP_FOOTAGE_TEST_CORPUS").map(std::path::PathBuf::from)
        else {
            return;
        };
        set(true, false);
        let mut validator = crate::emit::validator::Validator::load(
            crate::emit::validator::Validator::default_path().as_deref(),
        )
        .ok();
        #[cfg(feature = "host")]
        let host = if std::env::var("LARP_HDR_TEST_PIPELINES").as_deref() == Ok("1") {
            Some(crate::emit::host::Host::new().expect("D3D12 host"))
        } else {
            None
        };
        let mut failures = Vec::new();
        let mut validated = 0usize;
        #[cfg_attr(not(feature = "host"), allow(unused_mut))]
        let mut pso_ok = 0usize;
        for &(hash, layout_flags, mode) in footage::FOOTAGE {
            let path = corpus.join(format!("{hash:016x}.dxbc"));
            let input = std::fs::read(&path)
                .unwrap_or_else(|e| panic!("missing footage fixture {hash:016x}: {e}"));
            let container = crate::Container::parse(&input).unwrap();
            let program = super::super::translated_program(&container).unwrap();
            let p = crate::spill::build(&program).unwrap();
            let s = sites(&p, hash);
            if s.footage.is_none() {
                eprintln!("FAIL sites {hash:016x} layout={layout_flags:#x} mode={mode}");
                failures.push(hash);
                continue;
            }
            let mut translated = super::super::translate(&input).unwrap_or_else(|e| {
                panic!("footage {hash:016x} (layout={layout_flags:#x}, mode={mode}) translate failed: {e}")
            });
            if let Some(ref mut v) = validator {
                v.validate(&mut translated.dxil).unwrap_or_else(|e| {
                    panic!("footage {hash:016x} (layout={layout_flags:#x}, mode={mode}) dxil.dll failed: {e}")
                });
                validated += 1;
            }
            #[cfg(feature = "host")]
            if let Some(ref h) = host {
                crate::emit::host::stub_vs(&translated)
                    .and_then(|vs| h.pipeline(&vs, &translated).map(drop))
                    .unwrap_or_else(|e| {
                        panic!("footage {hash:016x} (layout={layout_flags:#x}, mode={mode}) D3D12 PSO failed: {e}")
                    });
                pso_ok += 1;
            }
        }
        eprintln!(
            "footage corpus: total={} failed={} dxil_ok={validated} pso_ok={pso_ok}",
            footage::FOOTAGE.len(),
            failures.len()
        );
        assert!(failures.is_empty(), "missing footage join sites: {failures:016x?}");
    }

    #[test]
    fn corpus_joins_reach_the_expected_sites() {
        let Some(corpus) = std::env::var_os("LARP_HDR_TEST_CORPUS").map(std::path::PathBuf::from)
        else {
            return;
        };
        let vignette_only = std::env::var("LARP_HDR_TEST_MODE").as_deref() == Ok("vignette");
        set(!vignette_only, vignette_only);
        let mut validator = crate::emit::validator::Validator::load(
            crate::emit::validator::Validator::default_path().as_deref(),
        )
        .ok();
        #[cfg(feature = "host")]
        let host = if std::env::var("LARP_HDR_TEST_PIPELINES").as_deref() == Ok("1") {
            Some(crate::emit::host::Host::new().expect("D3D12 host"))
        } else {
            None
        };
        let mut failures = Vec::new();
        for &hash in PROGRAMS
            .iter()
            .chain(BLITS)
            .chain(LUT_BAKERS)
            .chain(UI_BLITS)
            .chain(CALIBRATION)
            .chain(SCREENSHOTS)
            .chain(UI_BLURS)
            .chain(LATE_COMPOSITES)
            .chain(BILATERAL_GRIDS)
        {
            let path = corpus.join(format!("{hash:016x}.dxbc"));
            if !path.is_file() && !PROGRAMS.contains(&hash) {
                eprintln!("missing fixture {hash:016x}");
                continue;
            }
            let input = std::fs::read(path).unwrap();
            let container = crate::Container::parse(&input).unwrap();
            let program = super::super::translated_program(&container).unwrap();
            let p = crate::spill::build(&program).unwrap();
            let sites = sites(&p, hash);
            eprintln!(
                "{hash:016x} lut={:?} masks={:?} bloom={:?} blit={:?} brightness={:?} baker={:?} ui={:?} cal={:?} shot={:?} blur={:?} sdr_fx={:?} fg={:?} comp_fx={:?}",
                sites.lut.map(|s| s.sample),
                sites.masks,
                sites.bloom,
                sites.blit.map(|s| s.shoulder),
                sites.blit.and_then(|s| s.brightness.map(|b| b.map(|x| x.0))),
                sites.lut_baker,
                sites.ui_blit,
                sites.calibration.map(|c| c.sample),
                sites.screenshot.map(|s| s.sample),
                sites.ui_blur.map(|u| u.export),
                sites.sdr_effects.map(|s| (s.vig_white, s.composite_decode.map(|d| d.0), s.late_encode.map(|e| e.0), s.late_export)),
                sites.sdr_effects.and_then(|s| s.film_grain.map(|g| g.blend_load)),
                sites.composite_effects.map(|e| (
                    e.dynamic_gradient.muls[0].0,
                    e.bloom_weight.0,
                    e.bloom_vignette.map(|v| v.0),
                    e.lens_flare.map(|l| l.0),
                    e.local_exposure.map(|l| l.load),
                    e.scotopic_weight.map(|s| s.0),
                )),
            );
            if PROGRAMS.contains(&hash) {
                let is_noise = matches!(
                    hash,
                    0x0d51_6ef9_c316_e80e
                        | 0x21da_915f_3071_c7a5
                        | 0x31d2_5b75_128c_30a0
                        | 0x5970_ee6d_bc47_ec61
                        | 0x7a5b_7c59_1df6_8abf
                        | 0x7e42_3c68_e634_6a24
                        | 0xbe9c_4e35_19c1_360a
                        | 0xedc1_d860_ca8c_db6f
                );
                if (!vignette_only
                    && (sites.lut.is_none()
                        || sites.sdr_effects.and_then(|s| s.composite_decode).is_none()
                        || sites.composite_effects.is_none_or(|e| {
                            e.lens_flare.is_none()
                                || e.local_exposure.is_none()
                                || e.scotopic_weight.is_none()
                        })
                        || sites
                            .lut
                            .zip(sites.sdr_effects.and_then(|s| s.composite_decode))
                            .zip(sites.composite_effects.and_then(|e| e.scotopic_weight))
                            .is_none_or(|((lut, (decode, _)), (scotopic, _))| {
                                decode.0 <= lut.sample.0 || decode.0 <= scotopic.0
                            })
                        || (is_noise && sites.sdr_effects.and_then(|s| s.film_grain).is_none())))
                    || sites.masks.iter().any(Option::is_none)
                    || (finite_composite(hash) && sites.bloom.is_none())
                {
                    failures.push(hash);
                }
            }
            if BILATERAL_GRIDS.contains(&hash)
                && (sites.masks[0].is_none() || (!vignette_only && sites.composite_effects.is_none()))
            {
                failures.push(hash);
            }
            if LATE_COMPOSITES.contains(&hash)
                && (sites.masks[0].is_none()
                    || (!vignette_only
                        && sites
                            .sdr_effects
                            .is_none_or(|s| s.film_grain.is_none() || s.late_encode.is_none() || s.late_export.is_none())))
            {
                failures.push(hash);
            }
            if !vignette_only {
                if hash == BLITS[0] && sites.blit.and_then(|s| s.brightness).is_none() {
                    failures.push(hash);
                }
                if LUT_BAKERS.contains(&hash) && sites.lut_baker.is_none() {
                    failures.push(hash);
                }
                if UI_BLITS.contains(&hash) && sites.ui_blit.is_none() {
                    failures.push(hash);
                }
                if CALIBRATION.contains(&hash) && sites.calibration.is_none() {
                    failures.push(hash);
                }
                if SCREENSHOTS.contains(&hash) && sites.screenshot.is_none() {
                    failures.push(hash);
                }
                if UI_BLURS.contains(&hash) && sites.ui_blur.is_none() {
                    failures.push(hash);
                }
            }
            let mut translated = super::super::translate(&input).unwrap();
            if let Some(ref mut v) = validator {
                v.validate(&mut translated.dxil)
                    .unwrap_or_else(|e| panic!("{hash:016x} failed dxil.dll validation: {e}"));
            }
            #[cfg(feature = "host")]
            if let Some(ref h) = host {
                let res = match translated.stage {
                    crate::HwStage::Cs => h.compute_pipeline(&translated).map(drop),
                    _ => crate::emit::host::stub_vs(&translated)
                        .and_then(|vs| h.pipeline(&vs, &translated).map(drop)),
                };
                if let Err(e) = res {
                    if translated.stage == crate::HwStage::Cs && BILATERAL_GRIDS.contains(&hash)
                        && e.contains("The parameter is incorrect.")
                    {
                        eprintln!("{hash:016x}: skipped wave64 CS D3D12 PSO on 32-lane device (dxil.dll valid)");
                    } else {
                        panic!("{hash:016x} failed D3D12 PSO: {e}");
                    }
                }
            }
            if let Some(dir) =
                std::env::var_os("LARP_HDR_TEST_OUTPUT").map(std::path::PathBuf::from)
            {
                std::fs::write(dir.join(format!("{hash:016x}.dxil")), &translated.dxil).unwrap();
            }
        }
        assert!(
            failures.is_empty(),
            "missing HDR join sites: {failures:016x?}"
        );
    }

    #[test]
    fn mode_tags_are_distinct() {
        let hdr = Settings {
            join: true,
            vignette_off: false,
        };
        let override_only = Settings {
            join: false,
            vignette_off: true,
        };
        for &hash in PROGRAMS {
            assert_eq!(tag(hash, hdr), Some(41));
            assert_eq!(tag(hash, override_only), Some(43));
            assert_eq!(tag(hash, Settings::default()), None);
        }
        for &hash in BLITS {
            assert_eq!(tag(hash, hdr), Some(42));
            assert_eq!(tag(hash, override_only), None);
            assert_eq!(tag(hash, Settings::default()), None);
        }
        for &hash in LUT_BAKERS {
            assert_eq!(tag(hash, hdr), Some(44));
            assert_eq!(tag(hash, override_only), None);
            assert_eq!(tag(hash, Settings::default()), None);
        }
        for &hash in LATE_COMPOSITES {
            assert_eq!(tag(hash, hdr), Some(49));
            assert_eq!(tag(hash, override_only), Some(50));
            assert_eq!(tag(hash, Settings::default()), None);
        }
        for &hash in BILATERAL_GRIDS {
            assert_eq!(tag(hash, hdr), Some(51));
            assert_eq!(tag(hash, override_only), Some(52));
            assert_eq!(tag(hash, Settings::default()), None);
        }
        for (slice, expected) in [
            (UI_BLITS, 45),
            (CALIBRATION, 46),
            (SCREENSHOTS, 47),
            (UI_BLURS, 48),
        ] {
            for &hash in slice {
                assert_eq!(tag(hash, hdr), Some(expected));
                assert_eq!(tag(hash, override_only), None);
                assert_eq!(tag(hash, Settings::default()), None);
            }
        }
    }
}
