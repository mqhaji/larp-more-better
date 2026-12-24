//! Runtime hooks for composite grading, vignette strength, footage blends and the output shoulder.

mod footage;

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
/// `shaders/hdr/` (composite, output blit SDR-effects decode, LUT baker,
/// calibration, screenshot, UI blur, late composite, and footage blends).
pub(super) fn uses_join_ir(tag: u64) -> bool {
    matches!(tag, 41 | 42 | 44 | 46 | 47 | 48 | 49 | 53)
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

fn logged<T>(hash: u64, result: Result<T, &'static str>) -> Option<T> {
    result
        .map_err(|why| eprintln!("HDR-JOIN {hash:016x}: not joined: {why}"))
        .ok()
}

struct Code<'a> {
    p: &'a Program,
    text: Vec<Vec<String>>,
    defs: crate::det::HashMap<Value, Place>,
    idoms: Vec<usize>,
}

impl<'a> Code<'a> {
    fn new(p: &'a Program) -> Self {
        let order = crate::ir::reverse_postorder(&p.blocks);
        let mut index = vec![usize::MAX; p.blocks.len()];
        for (i, &b) in order.iter().enumerate() {
            index[b] = i;
        }
        let text = p
            .blocks
            .iter()
            .map(|b| b.insts.iter().map(|i| i.machine.text(p.wave64)).collect())
            .collect();
        let defs = p
            .blocks
            .iter()
            .enumerate()
            .flat_map(|(b, block)| {
                block.insts.iter().enumerate().flat_map(move |(i, inst)| {
                    inst.writes.iter().map(move |&(_, value)| (value, (b, i)))
                })
            })
            .collect();
        Self {
            p,
            text,
            defs,
            idoms: crate::ir::idoms(&p.blocks, &order, &index),
        }
    }

    fn insts(&self) -> impl Iterator<Item = (usize, usize, &'a Inst, &str)> {
        self.p
            .blocks
            .iter()
            .zip(&self.text)
            .enumerate()
            .flat_map(|(b, (block, text))| {
                block
                    .insts
                    .iter()
                    .zip(text)
                    .enumerate()
                    .map(move |(i, (inst, t))| (b, i, inst, t.as_str()))
            })
    }

    fn dominates(&self, (from, i): Place, (mut to, j): Place) -> bool {
        if from == to {
            return i < j;
        }
        loop {
            let next = self.idoms[to];
            if next == usize::MAX || next == to {
                return false;
            }
            if next == from {
                return true;
            }
            to = next;
        }
    }
}

fn unique<T>(mut items: impl Iterator<Item = T>) -> Option<T> {
    let first = items.next()?;
    items.next().is_none().then_some(first)
}

fn scalar(op: Operand) -> Option<u8> {
    match op {
        Operand::Scalar { code, .. } => Some(code),
        _ => None,
    }
}

fn s_load(inst: &Inst, name: &str, byte: i32) -> Option<(u8, u8)> {
    let Fields::Smem {
        base,
        data: Some(data),
        offset,
        soffset,
        ..
    } = inst.fields
    else {
        return None;
    };
    if inst.name() == name && offset == byte && scalar(soffset) == Some(NULL) {
        Some((scalar(base)?, scalar(data)?))
    } else {
        None
    }
}

/// All four descriptor dwords must come from the same table load.
fn descriptor(code: &Code, inst: &Inst, base: u8, byte: i32) -> Option<[Value; 2]> {
    let &(b, i) = code.defs.get(&inst.read(Reg::S(base))?)?;
    let load = &code.p.blocks[b].insts[i];
    let (table, dest) =
        s_load(load, "s_load_dwordx4", byte).or_else(|| s_load(load, "s_load_dwordx8", byte))?;
    for n in 0..4 {
        if inst.read(Reg::S(base + n))? != load.write(Reg::S(dest + n))? {
            return None;
        }
    }
    Some([load.read(Reg::S(table))?, load.read(Reg::S(table + 1))?])
}

fn find_cb_load(
    code: &Code,
    descriptor_byte: i32,
    name: &str,
    load_byte: i32,
    table: Option<[Value; 2]>,
) -> Option<(Place, Value, [Value; 2])> {
    unique(code.insts().filter_map(|(b, i, inst, _)| {
        let (base, data) = s_load(inst, name, load_byte)?;
        let actual = descriptor(code, inst, base, descriptor_byte)?;
        if table.is_some_and(|table| actual != table) {
            return None;
        }
        Some(((b, i), inst.write(Reg::S(data))?, actual))
    }))
}

/// The composite's vignette: the instruction (block, place) that makes its strength and the
/// register it writes. The join scales it by the layer's vignette setting (`LARP_HDR_VIGNETTE`).
///
/// The shape: an `image_sample` of one channel (`dmask:0x8`) of a 1-D texture into a register,
/// and the first `v_mul_legacy_f32 d, sN, src` reading that register after it in its block
/// (`PS_Composite*` writes `d == src`; `PS_LateComposite` writes a different register).
fn find_vignette(code: &Code) -> Result<(usize, usize, u8), &'static str> {
    unique(code.insts().filter_map(|(b, i, inst, t)| {
        if inst.name() != "v_mul_legacy_f32" {
            return None;
        }
        let o = operands(t);
        let [dest, scale, source] = o[..] else {
            return None;
        };
        if !scale.starts_with('s') {
            return None;
        }
        let dst_reg = vreg(dest)?;
        let src_reg = vreg(source)?;
        let &(sb, si) = code.defs.get(&inst.read(Reg::V(src_reg))?)?;
        let sample = &code.p.blocks[sb].insts[si];
        (code.dominates((sb, si), (b, i))
            && sample.name() == "image_sample"
            && matches!(
                sample.fields,
                Fields::Image {
                    dim: 0,
                    dmask: 8,
                    ..
                }
            ))
        .then_some((b, i, dst_reg))
    }))
    .ok_or("expected one vignette mask")
}

/// The composite's second vignette mask: the instruction (block, place) that makes it and its register.
///
/// The shape, as in 7c649c422f6208e4 (0x984 to 0x9b0): `v_mul_legacy_f32 d, sN, d`, then three
/// `v_fma_f32 t, c, x, -x` (a colour times a tint, less itself), then three
/// `v_fma_f32 y, t, d, x` or `v_fmac_f32 x, t, d` (that much of the tint, by the strength).
fn find_tint(code: &Code) -> Result<(usize, usize, u8), &'static str> {
    let mut found = None;
    for (b, texts) in code.text.iter().enumerate() {
        let insts = &code.p.blocks[b].insts;
        for i in 0..texts.len().saturating_sub(6) {
            let o = operands(&texts[i]);
            if !(texts[i].starts_with("v_mul_legacy_f32 ")
                && o.len() == 3
                && o[0] == o[2]
                && o[1].starts_with('s'))
            {
                continue;
            }
            let d = o[0];
            let Some(r) = vreg(d) else { continue };
            let Some(strength) = insts[i].write(Reg::V(r)) else {
                continue;
            };
            let mut tints: Vec<_> = (1..=3)
                .filter_map(|k| {
                    let a = operands(&texts[i + k]);
                    if !texts[i + k].starts_with("v_fma_f32 ")
                        || a.len() != 4
                        || a[3].strip_prefix('-') != Some(a[2])
                    {
                        return None;
                    }
                    let reg = Reg::V(vreg(a[0])?);
                    Some((reg, insts[i + k].write(reg)?))
                })
                .collect();
            let blends = tints.len() == 3
                && (4..=6).all(|k| {
                    let a = operands(&texts[i + k]);
                    let inst = &insts[i + k];
                    if !matches!(inst.name(), "v_fma_f32" | "v_fmac_f32")
                        || a.len() < 3
                        || a[2] != d
                        || inst.read(Reg::V(r)) != Some(strength)
                    {
                        return false;
                    }
                    let Some(reg) = vreg(a[1]).map(Reg::V) else {
                        return false;
                    };
                    let Some(index) = tints
                        .iter()
                        .position(|&(tr, v)| reg == tr && inst.read(tr) == Some(v))
                    else {
                        return false;
                    };
                    tints.swap_remove(index);
                    true
                });
            if blends {
                if found.is_some() {
                    return Err("the HDR join: two tints of the shape");
                }
                found = Some((b, i, r));
            }
        }
    }
    found.ok_or("the HDR join: no tint of the shape")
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

fn find_blit(code: &Code, hash: u64) -> Result<Blit, &'static str> {
    let (mode_place, mode, table) = find_cb_load(code, 0, "s_buffer_load_dwordx2", 0x58, None)
        .ok_or("output mode does not come from the display view")?;
    // Calibration and display controls come from different entries in that same table.
    if !code.insts().any(|(_, _, inst, _)| {
        s_load(inst, "s_load_dwordx4", 0x60)
            .or_else(|| s_load(inst, "s_load_dwordx8", 0x60))
            .is_some_and(|(base, _)| {
                [inst.read(Reg::S(base)), inst.read(Reg::S(base + 1))] == table.map(Some)
            })
    }) {
        return Err("output display and calibration views do not share a table");
    }
    let (shoulder, reg) = unique(code.insts().filter_map(|(b, i, inst, t)| {
        if inst.name() != "v_mul_legacy_f32" || !code.dominates(mode_place, (b, i)) {
            return None;
        }
        let reg = vreg(*operands(t).first()?)?;
        let factor = inst.write(Reg::V(reg))?;
        let next = code.p.blocks[b].insts.get(i + 1..i + 4)?;
        next.iter()
            .all(|n| {
                n.name() == "v_mul_legacy_f32"
                    && n.read(Reg::V(reg)) == Some(factor)
                    && n.write(Reg::V(reg)).is_none()
            })
            .then_some(((b, i), reg))
    }))
    .ok_or("expected one output shoulder")?;
    let brightness = find_blit_brightness(code, table, mode_place);
    if hash == BLITS[0] && brightness.is_none() {
        return Err("expected output brightness mapping");
    }
    Ok(Blit {
        shoulder,
        reg,
        mode,
        brightness,
    })
}

fn find_blit_brightness(
    code: &Code,
    table: [Value; 2],
    mode_place: Place,
) -> Option<[(Place, u8, Value); 3]> {
    let (_, pivot, _) = find_cb_load(code, 0x60, "s_buffer_load_dword", 0x78, Some(table))?;
    let (_, input_scale, _) = find_cb_load(code, 0x60, "s_buffer_load_dword", 0x8c, Some(table))?;
    let (_, output_scale, _) = find_cb_load(code, 0x60, "s_buffer_load_dword", 0x94, Some(table))?;
    let reads_val = |inst: &Inst, val: Value| inst.reads.iter().any(|&(_, v)| v == val);
    let mut found = Vec::with_capacity(3);
    for (_, _, inst, t) in code.insts() {
        if inst.name() != "v_fma_f32" || !reads_val(inst, input_scale) || !reads_val(inst, pivot) {
            continue;
        }
        let ops = operands(t);
        if ops.len() != 4 || !ops[3].starts_with('-') {
            continue;
        }
        let dst1 = vreg(ops[0])?;
        let fma1_out = inst.write(Reg::V(dst1))?;
        let raw_op = [ops[1], ops[2]].into_iter().find(|o| o.starts_with('v'))?;
        let raw_val = read(inst, vreg(raw_op)?)?;
        let fma2_out = unique(code.insts().filter_map(|(_, _, n, nt)| {
            if n.name() != "v_fma_f32"
                || !reads_val(n, fma1_out)
                || !reads_val(n, output_scale)
                || !reads_val(n, pivot)
            {
                return None;
            }
            let nops = operands(nt);
            if nops.len() != 4 || nops[3].starts_with('-') {
                return None;
            }
            n.write(Reg::V(vreg(nops[0])?))
        }))?;
        let max_site = unique(code.insts().filter_map(|(mb, mi, m, mt)| {
            if m.name() != "v_max_f32"
                || !reads_val(m, fma2_out)
                || !code.dominates(mode_place, (mb, mi))
            {
                return None;
            }
            let mops = operands(mt);
            if mops.len() != 3 || mops[1] != "0" {
                return None;
            }
            Some(((mb, mi), vreg(mops[0])?, raw_val))
        }))?;
        found.push(max_site);
    }
    <[_; 3]>::try_from(found).ok()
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

fn operands(text: &str) -> Vec<&str> {
    text.split_once(' ').map_or_else(Vec::new, |(_, o)| {
        o.split(", ")
            .map(|x| x.split(' ').next().unwrap_or(""))
            .collect()
    })
}

fn vreg(x: &str) -> Option<u8> {
    x.strip_prefix('v').and_then(|n| n.parse().ok())
}

/// The value `inst` reads from VGPR `r`.
fn read(inst: &Inst, r: u8) -> Option<Value> {
    inst.read(Reg::V(r))
}

/// The join's site in `p`, read from its code, or why it is not found.
///
/// The shape, as in 7c649c422f6208e4: three `v_add_f32 d, lit(0x3b4b7e21), s` (the ungraded
/// picture plus a constant: red, blue, green in that order); three
/// `v_mul_legacy_f32 d, lit(0x41600000), s` (times 14); then in the same block the 3-D
/// `image_sample_lz` whose first coordinate was last written by `v_fma_f32 c, scale, t, offset`.
fn find(code: &Code) -> Result<(Site, [Place; 3]), &'static str> {
    let p = code.p;
    let mut found = None;
    let mut scaled = Vec::with_capacity(3);
    for (b, texts) in code.text.iter().enumerate() {
        scaled.clear();
        for (i, t) in texts.iter().enumerate() {
            let inst = &p.blocks[b].insts[i];
            if inst.name() == "v_mul_legacy_f32" {
                let a = operands(t);
                if a.len() == 3 && a[1] == "lit(0x41600000)" {
                    let d = vreg(a[0]).ok_or("grading scale destination is not a register")?;
                    scaled.push(
                        inst.write(Reg::V(d))
                            .ok_or("grading scale is not written")?,
                    );
                }
            }
            if let Fields::Image { dim, .. } = inst.fields {
                if inst.name() == "image_sample_lz" && dim == 2 && scaled.len() == 3 {
                    if found.is_some() {
                        return Err("expected one grading LUT sample");
                    }
                    found = Some((b, i, [scaled[0], scaled[1], scaled[2]]));
                }
                scaled.clear();
            }
        }
    }
    let (sb, si, scaled) = found.ok_or("the HDR join: no sample of the grading LUT's shape")?;
    let sample = &p.blocks[sb].insts[si];
    let stext = sample.machine.text(p.wave64);
    // (`image_sample_lz v[14:16], v[10:12], ...`: the coordinates' first register)
    let coord = operands(&stext)
        .get(1)
        .and_then(|c| c.strip_prefix("v["))
        .and_then(|c| c.split(':').next())
        .and_then(|n| n.parse::<u8>().ok())
        .ok_or("the HDR join: the LUT's coordinates")?;
    let fma = p.blocks[sb].insts[..si]
        .iter()
        .rev()
        .find(|x| x.write(Reg::V(coord)).is_some())
        .ok_or("the HDR join: the LUT's first coordinate is not made in the sample's block")?;
    let ftext = fma.machine.text(p.wave64);
    let fa = operands(&ftext);
    if !(ftext.starts_with("v_fma_f32 ") && fa.len() == 4) {
        return Err("the HDR join: the LUT's first coordinate is not a multiply-add");
    }
    let lut_scale = vreg(fa[1])
        .and_then(|r| read(fma, r))
        .ok_or("the HDR join: the coordinate's scale")?;
    let lut_offset = vreg(fa[3])
        .and_then(|r| read(fma, r))
        .ok_or("the HDR join: the coordinate's offset")?;
    // The ungraded picture: the adds of 0.003105..., as they come: red, blue, green.
    let mut adds = Vec::with_capacity(3);
    let mut dominators = vec![sb];
    while let Some(&last) = dominators.last() {
        let parent = code.idoms[last];
        if parent == last || parent == usize::MAX {
            break;
        }
        dominators.push(parent);
    }
    for b in dominators.into_iter().rev() {
        let end = if b == sb { si } else { code.text[b].len() };
        for (i, t) in code.text[b][..end].iter().enumerate() {
            let a = operands(t);
            if t.starts_with("v_add_f32 ") && a.len() == 3 && a[1] == "lit(0x3b4b7e21)" {
                let inst = &p.blocks[b].insts[i];
                adds.push((
                    (b, i),
                    vreg(a[2])
                        .and_then(|r| read(inst, r))
                        .ok_or("ungraded input is not a register")?,
                ));
            }
        }
    }
    let [(r, red), (b, blue), (g, green)] = adds[..] else {
        return Err("expected three dominating ungraded inputs");
    };
    Ok((
        Site {
            sample: (sb, si),
            ungraded: [red, green, blue],
            grade_log: scaled,
            lut_scale,
            lut_offset,
            hdr_flag: None,
        },
        [r, g, b],
    ))
}

fn find_lut_baker(code: &Code) -> Result<LutBaker, &'static str> {
    let (lut_site, _, lut_table) = find_cb_load(code, 0x40, "s_buffer_load_dword", 0, None)
        .ok_or("LUT baker coding buffer load (+0x40, 0) not found")?;
    let (params_site, _, _) =
        find_cb_load(code, 0x00, "s_buffer_load_dwordx4", 0x134, Some(lut_table))
            .ok_or("LUT baker parameter buffer load (+0x00, 0x134) not found")?;
    let store_site = unique(code.insts().filter_map(|(b, i, inst, _)| {
        let Fields::Image {
            rsrc,
            dim: 2,
            dmask: 0xf,
            ..
        } = inst.fields
        else {
            return None;
        };
        if inst.name() != "image_store" {
            return None;
        }
        let actual = descriptor(code, inst, scalar(rsrc)?, 0x20)?;
        (actual == lut_table).then_some((b, i))
    }))
    .ok_or("expected one 3D image_store (+0x20) in LUT baker")?;
    let gamut_compress = code.insts().any(|(_, _, inst, _)| {
        s_load(inst, "s_buffer_load_dwordx8", 0x10).is_some_and(|(base, _)| {
            descriptor(code, inst, base, 0x40) == Some(lut_table)
        })
    });
    Ok(LutBaker {
        params_site,
        lut_site,
        store_site,
        gamut_compress,
    })
}

fn find_ui_blit(code: &Code) -> Result<UiBlit, &'static str> {
    let (_, _, table) = find_cb_load(code, 0x40, "s_buffer_load_dword", 0x78, None)
        .ok_or("UI blit pivot load (+0x40, 0x78) not found")?;
    if find_cb_load(code, 0x40, "s_buffer_load_dword", 0x8c, Some(table)).is_none()
        || find_cb_load(code, 0x40, "s_buffer_load_dword", 0x94, Some(table)).is_none()
    {
        return Err("UI blit scale loads (+0x40, 0x8c/0x94) not found");
    }
    let (scale, reg) = unique(code.insts().filter_map(|(b, i, inst, t)| {
        if inst.name() != "v_mul_legacy_f32" {
            return None;
        }
        let reg = vreg(*operands(t).first()?)?;
        let factor = inst.write(Reg::V(reg))?;
        let end = (i + 5).min(code.p.blocks[b].insts.len());
        let mut uses = 0;
        for n in &code.p.blocks[b].insts[i + 1..end] {
            if n.write(Reg::V(reg)).is_some() {
                return None;
            }
            if n.name() == "v_mul_legacy_f32" && n.read(Reg::V(reg)) == Some(factor) {
                uses += 1;
            }
        }
        (uses == 3).then_some(((b, i), reg))
    }))
    .ok_or("expected one UI blit inverse brightness scale")?;
    Ok(UiBlit { scale, reg })
}

fn sample_2d_rgb(code: &Code, table: [Value; 2], descriptor_byte: i32) -> Option<(Place, [Value; 3])> {
    unique(code.insts().filter_map(|(b, i, inst, t)| {
        let Fields::Image {
            rsrc,
            dim: 1,
            dmask: 7,
            ..
        } = inst.fields
        else {
            return None;
        };
        if b != 0
            || inst.name() != "image_sample_lz"
            || descriptor(code, inst, scalar(rsrc)?, descriptor_byte) != Some(table)
        {
            return None;
        }
        let dst = *operands(t).first()?;
        let base = dst
            .strip_prefix("v[")
            .and_then(|s| s.split(':').next())
            .and_then(|n| n.parse::<u8>().ok())?;
        let rgb = [
            inst.write(Reg::V(base))?,
            inst.write(Reg::V(base + 1))?,
            inst.write(Reg::V(base + 2))?,
        ];
        Some(((b, i), rgb))
    }))
}

fn find_calibration(code: &Code) -> Result<Calibration, &'static str> {
    let (params_site, _, table) =
        find_cb_load(code, 0x00, "s_buffer_load_dwordx4", 0x134, None)
            .ok_or("calibration params load (+0x00, 0x134) not found")?;
    let (sample, scene) = sample_2d_rgb(code, table, 0x20)
        .ok_or("expected one 2D scene sample (+0x20) in calibration pass")?;
    Ok(Calibration {
        params_site,
        sample,
        scene,
    })
}

fn find_screenshot(code: &Code) -> Result<Screenshot, &'static str> {
    let (_, _, table) = find_cb_load(code, 0x20, "s_buffer_load_dword", 0x78, None)
        .ok_or("screenshot pivot load (+0x20, 0x78) not found")?;
    if find_cb_load(code, 0x20, "s_buffer_load_dword", 0x8c, Some(table)).is_none()
        || find_cb_load(code, 0x20, "s_buffer_load_dword", 0x94, Some(table)).is_none()
    {
        return Err("screenshot scale loads (+0x20, 0x8c/0x94) not found");
    }
    let (sample, frame) = sample_2d_rgb(code, table, 0x00)
        .ok_or("expected one 2D frame sample (+0x00) in screenshot pass")?;
    Ok(Screenshot { sample, frame })
}

fn find_ui_blur(code: &Code) -> Result<UiBlur, &'static str> {
    let (desc_vals, gamma) = unique(code.insts().filter_map(|(_, _, inst, _)| {
        let (base, data) = s_load(inst, "s_buffer_load_dwordx4", 0x20)?;
        let desc = (0..4)
            .map(|n| inst.read(Reg::S(base + n)))
            .collect::<Option<Vec<_>>>()?;
        let desc: [Value; 4] = desc.try_into().ok()?;
        let &(db, di) = code.defs.get(&desc[0])?;
        let dload = &code.p.blocks[db].insts[di];
        if !matches!(dload.name(), "s_load_dwordx4" | "s_load_dwordx8") {
            return None;
        }
        Some((desc, inst.write(Reg::S(data + 3))?))
    }))
    .ok_or("expected one UI blur tone-map constant load (0x20)")?;
    let (scale, contrast, pivot) = unique(code.insts().filter_map(|(_, _, inst, _)| {
        let (base, data) = s_load(inst, "s_buffer_load_dwordx4", 0x34)?;
        let actual: [Value; 4] = (0..4)
            .map(|n| inst.read(Reg::S(base + n)))
            .collect::<Option<Vec<_>>>()?
            .try_into()
            .ok()?;
        if actual != desc_vals {
            return None;
        }
        Some((
            inst.write(Reg::S(data))?,
            inst.write(Reg::S(data + 1))?,
            inst.write(Reg::S(data + 2))?,
        ))
    }))
    .ok_or("expected one UI blur grade constant load (0x34)")?;
    let reads_val = |inst: &Inst, val: Value| inst.reads.iter().any(|&(_, v)| v == val);
    let mut r = None;
    let mut g = None;
    let mut b = None;
    for (_, _, inst, t) in code.insts() {
        if inst.name() != "v_fma_f32" || !reads_val(inst, scale) || !reads_val(inst, pivot) {
            continue;
        }
        let ops = operands(t);
        if ops.len() != 4 || !ops[3].starts_with('-') {
            continue;
        }
        let dst1 = vreg(ops[0]).ok_or("UI blur fma1 dst")?;
        let fma1_out = inst.write(Reg::V(dst1)).ok_or("UI blur fma1 out")?;
        let raw_op = [ops[1], ops[2]]
            .into_iter()
            .find(|o| o.starts_with('v'))
            .ok_or("UI blur raw input")?;
        let raw_val = read(inst, vreg(raw_op).ok_or("UI blur raw vreg")?)
            .ok_or("UI blur raw value")?;
        let fma2_out = unique(code.insts().filter_map(|(_, _, n, nt)| {
            if n.name() != "v_fma_f32"
                || !reads_val(n, fma1_out)
                || !reads_val(n, contrast)
                || !reads_val(n, pivot)
            {
                return None;
            }
            let nops = operands(nt);
            if nops.len() != 4 || nops[3].starts_with('-') {
                return None;
            }
            n.write(Reg::V(vreg(nops[0])?))
        }))
        .ok_or("UI blur fma2 not unique")?;
        let max_out = unique(code.insts().filter_map(|(_, _, m, mt)| {
            if m.name() != "v_max_f32" || !reads_val(m, fma2_out) {
                return None;
            }
            let mops = operands(mt);
            if mops.len() != 3 || mops[1] != "0" {
                return None;
            }
            m.write(Reg::V(vreg(mops[0])?))
        }))
        .ok_or("UI blur max not unique")?;
        let weight = unique(code.insts().filter_map(|(_, _, l, lt)| {
            if !matches!(l.name(), "v_mul_legacy_f32" | "v_fmac_f32") || !reads_val(l, max_out) {
                return None;
            }
            let lops = operands(lt);
            matches!(
                lops.get(1).copied(),
                Some("lit(0x3e8b6190)" | "lit(0x3f2c909e)" | "lit(0x3d5be98b)")
            )
            .then_some(lops[1])
        }))
        .ok_or("UI blur luminance weight not found")?;
        match weight {
            "lit(0x3e8b6190)" if r.is_none() => r = Some(raw_val),
            "lit(0x3f2c909e)" if g.is_none() => g = Some(raw_val),
            "lit(0x3d5be98b)" if b.is_none() => b = Some(raw_val),
            _ => return Err("duplicate or unexpected UI blur channel weight"),
        }
    }
    let export = unique(code.insts().filter_map(|(eb, ei, inst, _)| {
        matches!(inst.fields, Fields::Exp { target: 0, .. }).then_some((eb, ei))
    }))
    .ok_or("expected one color export 0 in UI blur pass")?;
    Ok(UiBlur {
        export,
        ap1: [
            r.ok_or("UI blur missing red channel")?,
            g.ok_or("UI blur missing green channel")?,
            b.ok_or("UI blur missing blue channel")?,
        ],
        gamma,
    })
}

fn find_cb_load_reg(
    code: &Code,
    descriptor_byte: i32,
    name: &str,
    load_byte: i32,
    table: Option<[Value; 2]>,
) -> Option<(Place, u8, [Value; 2])> {
    unique(code.insts().filter_map(|(b, i, inst, _)| {
        let (base, data) = s_load(inst, name, load_byte)?;
        let actual = descriptor(code, inst, base, descriptor_byte)?;
        if table.is_some_and(|t| actual != t) {
            return None;
        }
        Some(((b, i), data, actual))
    }))
}

fn find_film_grain(
    code: &Code,
    params_desc_byte: i32,
    table: Option<[Value; 2]>,
) -> Result<Option<FilmGrain>, &'static str> {
    let Some((_, film_data, actual_table)) =
        find_cb_load_reg(code, params_desc_byte, "s_buffer_load_dwordx4", 0x90, table)
    else {
        return Ok(None);
    };
    let film_inst = code
        .insts()
        .find_map(|(_, _, inst, _)| {
            let (base, data) = s_load(inst, "s_buffer_load_dwordx4", 0x90)?;
            (data == film_data
                && descriptor(code, inst, base, params_desc_byte) == Some(actual_table))
            .then_some(inst)
        })
        .ok_or("film grain flags load vanished")?;
    let soft_light = film_inst
        .write(Reg::S(film_data + 2))
        .ok_or("film grain soft_light write")?;
    let overlay = film_inst
        .write(Reg::S(film_data + 3))
        .ok_or("film grain overlay write")?;
    let (blend_load, blend_data, _) =
        find_cb_load_reg(code, params_desc_byte, "s_buffer_load_dwordx8", 0x70, Some(actual_table))
            .ok_or("expected film grain blend load (0x70)")?;
    let (sb, grain_val, one_minus_2g) = unique(code.insts().filter_map(|(b, _, inst, t)| {
        if inst.name() != "v_fma_f32" {
            return None;
        }
        let ops = operands(t);
        if ops.len() != 4 || ops[2] != "-2.0" || ops[3] != "1.0" {
            return None;
        }
        let dst = vreg(ops[0])?;
        let grain = vreg(ops[1])?;
        Some((b, inst.read(Reg::V(grain))?, inst.write(Reg::V(dst))?))
    }))
    .ok_or("expected one film grain soft-light (1 - 2g) instruction")?;
    let reads_val = |inst: &Inst, val: Value| inst.reads.iter().any(|&(_, v)| v == val);
    let two_g = unique(
        code.p.blocks[sb]
            .insts
            .iter()
            .zip(&code.text[sb])
            .filter_map(|(inst, t)| {
                if inst.name() != "v_add_f32" {
                    return None;
                }
                let ops = operands(t);
                if ops.len() != 3 || ops[1] != ops[2] {
                    return None;
                }
                let dst = vreg(ops[0])?;
                let src = vreg(ops[1])?;
                (inst.read(Reg::V(src))? == grain_val).then_some(inst.write(Reg::V(dst))?)
            }),
    )
    .ok_or("expected one film grain soft-light (2g) instruction")?;
    let sqrts: Vec<_> = code.p.blocks[sb]
        .insts
        .iter()
        .zip(&code.text[sb])
        .enumerate()
        .filter_map(|(i, (inst, t))| {
            if inst.name() != "v_sqrt_f32" {
                return None;
            }
            let ops = operands(t);
            let dst = vreg(*ops.first()?)?;
            let src = vreg(*ops.get(1)?)?;
            Some(((sb, i), dst, inst.read(Reg::V(src))?))
        })
        .collect();
    let sqrts: [_; 3] = sqrts
        .try_into()
        .map_err(|_| "expected three film grain soft-light v_sqrt_f32 instructions")?;
    let darks: Vec<_> = code.p.blocks[sb]
        .insts
        .iter()
        .zip(&code.text[sb])
        .enumerate()
        .filter_map(|(i, (inst, t))| {
            if !matches!(inst.name(), "v_fma_f32" | "v_fmac_f32")
                || !reads_val(inst, one_minus_2g)
                || !reads_val(inst, two_g)
            {
                return None;
            }
            let ops = operands(t);
            let dst = vreg(*ops.first()?)?;
            let color_val = match inst.name() {
                "v_fma_f32" => {
                    let c_op = *ops.get(2)?;
                    inst.read(Reg::V(vreg(c_op)?))?
                }
                _ => {
                    let c_op = *ops.get(2)?;
                    inst.read(Reg::V(vreg(c_op)?))?
                }
            };
            Some(((sb, i), dst, one_minus_2g, color_val, two_g))
        })
        .collect();
    let darks: [_; 3] = darks
        .try_into()
        .map_err(|_| "expected three film grain soft-light dark-branch instructions")?;
    Ok(Some(FilmGrain {
        blend_load,
        strength_reg: blend_data + 4,
        compress_reg: blend_data + 6,
        soft_light,
        overlay,
        sqrts,
        darks,
    }))
}

fn find_composite_sdr_effects(
    code: &Code,
    lut_sample: Option<Place>,
) -> Result<SdrEffects, &'static str> {
    let (_, use_luts, table) = find_cb_load(code, 0x540, "s_buffer_load_dword", 0x514, None)
        .ok_or("composite use_luts load (+0x540, 0x514) not found")?;
    let (vw_place, vw_data, _) =
        find_cb_load_reg(code, 0x540, "s_buffer_load_dwordx8", 0x230, Some(table))
            .ok_or("composite vignette white load (+0x540, 0x230) not found")?;
    let film_grain = find_film_grain(code, 0x540, Some(table))?;
    let exp_place = unique(code.insts().filter_map(|(eb, ei, inst, _)| {
        matches!(inst.fields, Fields::Exp { target: 0, .. }).then_some((eb, ei))
    }))
    .ok_or("expected one color export 0 in composite")?;
    let composite_decode = unique(code.insts().filter_map(|(b, i, inst, t)| {
        if inst.name() != "v_mul_legacy_f32" {
            return None;
        }
        let ops = operands(t);
        if ops.len() != 3 || ops[1] != "lit(0x3f372474)" {
            return None;
        }
        if !code.dominates((b, i), exp_place) {
            return None;
        }
        if let Some(lut) = lut_sample
            && (code.dominates((b, i), lut) || b <= lut.0)
        {
            return None;
        }
        let acc_reg = vreg(ops[0])?;
        let g_acc = inst.write(Reg::V(acc_reg))?;
        let g_val = read(inst, vreg(ops[2])?)?;
        let block = &code.p.blocks[b];
        let texts = &code.text[b];
        let (j, r_val, rg_acc) = ((i + 1)..block.insts.len()).find_map(|j| {
            let inst_r = &block.insts[j];
            let ops_r = operands(&texts[j]);
            if inst_r.name() != "v_fmac_f32"
                || ops_r.len() != 3
                || ops_r[0] != ops[0]
                || ops_r[1] != "lit(0x3e59999a)"
                || inst_r.read(Reg::V(acc_reg)) != Some(g_acc)
            {
                return None;
            }
            Some((j, read(inst_r, vreg(ops_r[2])?)?, inst_r.write(Reg::V(acc_reg))?))
        })?;
        let (k, b_val) = ((j + 1)..block.insts.len()).find_map(|k| {
            let inst_b = &block.insts[k];
            let ops_b = operands(&texts[k]);
            if inst_b.name() != "v_fmac_f32"
                || ops_b.len() != 3
                || ops_b[0] != ops[0]
                || ops_b[1] != "lit(0x3d93a92a)"
                || inst_b.read(Reg::V(acc_reg)) != Some(rg_acc)
            {
                return None;
            }
            Some((k, read(inst_b, vreg(ops_b[2])?)?))
        })?;
        if [r_val, g_val, b_val]
            .iter()
            .any(|v| code.defs.get(v).is_some_and(|&(db, di)| db == b && di >= i && di <= k))
        {
            return None;
        }
        Some(((b, i), [r_val, g_val, b_val]))
    }))
    .ok_or("expected one post-LUT ComputeExposureLuminance before dither in composite")?;
    Ok(SdrEffects {
        use_luts: Some(use_luts),
        vig_white: (vw_place, vw_data + 6),
        film_grain,
        composite_decode: Some(composite_decode),
        late_encode: None,
        late_export: None,
    })
}

fn find_late_composite_sdr_effects(code: &Code) -> Result<SdrEffects, &'static str> {
    let (vw_place, vw_data, table) =
        find_cb_load_reg(code, 0x80, "s_buffer_load_dwordx8", 0x230, None)
            .ok_or("late composite vignette white load (+0x80, 0x230) not found")?;
    let film_grain = find_film_grain(code, 0x80, Some(table))?
        .ok_or("expected film grain in PS_LateComposite")?;
    let late_encode = unique(code.insts().filter_map(|(b, i, inst, t)| {
        let Fields::Image {
            rsrc,
            dim: 1,
            dmask: 0xf,
            ..
        } = inst.fields
        else {
            return None;
        };
        if inst.name() != "image_sample"
            || descriptor(code, inst, scalar(rsrc)?, 0x40) != Some(table)
        {
            return None;
        }
        let dst = *operands(t).first()?;
        let base = dst
            .strip_prefix("v[")
            .and_then(|s| s.split(':').next())
            .and_then(|n| n.parse::<u8>().ok())?;
        let rgb = [
            inst.write(Reg::V(base))?,
            inst.write(Reg::V(base + 1))?,
            inst.write(Reg::V(base + 2))?,
        ];
        Some(((b, i), rgb))
    }))
    .ok_or("expected one 2D scene sample (+0x40) in PS_LateComposite")?;
    let late_export = unique(code.insts().filter_map(|(eb, ei, inst, _)| {
        matches!(inst.fields, Fields::Exp { target: 0, .. }).then_some((eb, ei))
    }))
    .ok_or("expected one color export 0 in PS_LateComposite")?;
    Ok(SdrEffects {
        use_luts: None,
        vig_white: (vw_place, vw_data + 6),
        film_grain: Some(film_grain),
        composite_decode: None,
        late_encode: Some(late_encode),
        late_export: Some(late_export),
    })
}

/// Matches the 6 `v_mul_legacy_f32` instructions immediately before a branch that compute
/// `tmp[c] = scene[c] * gv[c]` and `out[c] = tmp[c] * gh[c]`.
fn find_dynamic_gradient(code: &Code) -> Result<DynamicGradient, &'static str> {
    let is_grad_curve = |v: Value| -> bool {
        let Some(&(db, di)) = code.defs.get(&v) else {
            return false;
        };
        let d = &code.p.blocks[db].insts[di];
        if d.name() != "v_fmac_f32" {
            return false;
        }
        d.reads.iter().any(|&(_, rv)| {
            code.defs.get(&rv).is_some_and(|&(sb, si)| {
                let s = &code.p.blocks[sb].insts[si];
                s.name() == "v_sub_f32"
                    && s.reads.iter().any(|&(_, sv)| {
                        code.defs
                            .get(&sv)
                            .is_some_and(|&(fb, fi)| code.p.blocks[fb].insts[fi].name() == "v_fmac_f32")
                    })
            })
        })
    };
    let mut found = Vec::new();
    for (b, texts) in code.text.iter().enumerate() {
        let insts = &code.p.blocks[b].insts;
        for (k, inst) in insts.iter().enumerate() {
            if inst.name() != "v_mul_legacy_f32" {
                continue;
            }
            let ops = operands(&texts[k]);
            if ops.len() != 3 {
                continue;
            }
            let (Some(dr), Some(ar), Some(cr)) = (vreg(ops[0]), vreg(ops[1]), vreg(ops[2])) else {
                continue;
            };
            let (Some(av), Some(cv)) = (inst.read(Reg::V(ar)), inst.read(Reg::V(cr))) else {
                continue;
            };
            // Check whether one operand is `tmp = scene * gv` and the other is `gh`.
            let candidate = [(av, cv), (cv, av)].into_iter().find_map(|(tmp_v, gh_v)| {
                if !is_grad_curve(gh_v) {
                    return None;
                }
                let &(tb, ti) = code.defs.get(&tmp_v)?;
                let t_inst = &code.p.blocks[tb].insts[ti];
                if t_inst.name() != "v_mul_legacy_f32" {
                    return None;
                }
                let t_ops = operands(&code.text[tb][ti]);
                if t_ops.len() != 3 {
                    return None;
                }
                let (tar, tcr) = (vreg(t_ops[1])?, vreg(t_ops[2])?);
                let (tav, tcv) = (t_inst.read(Reg::V(tar))?, t_inst.read(Reg::V(tcr))?);
                if is_grad_curve(tav) && !is_grad_curve(tcv) {
                    Some((tcv, tav, gh_v))
                } else if is_grad_curve(tcv) && !is_grad_curve(tav) {
                    Some((tav, tcv, gh_v))
                } else {
                    None
                }
            });
            if let Some((scene, gv, gh)) = candidate {
                found.push(((b, k), dr, scene, gv, gh));
            }
        }
    }
    let muls: [_; 3] = found
        .try_into()
        .map_err(|_| "expected dynamic gradient multiply block")?;
    Ok(DynamicGradient { muls })
}

fn find_clamped_fma_reading_pair(
    code: &Code,
    desc_byte: i32,
    load_byte: i32,
    table: [Value; 2],
) -> Option<(Place, u8)> {
    let (_, data, _) =
        find_cb_load_reg(code, desc_byte, "s_buffer_load_dwordx2", load_byte, Some(table))?;
    let load_inst = code.insts().find_map(|(_, _, inst, _)| {
        let (base, d) = s_load(inst, "s_buffer_load_dwordx2", load_byte)?;
        (d == data && descriptor(code, inst, base, desc_byte) == Some(table)).then_some(inst)
    })?;
    let s0 = load_inst.write(Reg::S(data))?;
    let s1 = load_inst.write(Reg::S(data + 1))?;
    unique(code.insts().filter_map(|(b, i, inst, t)| {
        if inst.name() != "v_fma_f32" || !t.ends_with(" clamp") {
            return None;
        }
        let reads0 = inst.reads.iter().any(|&(_, v)| v == s0);
        let reads1 = inst.reads.iter().any(|&(_, v)| v == s1);
        if !reads0 || !reads1 {
            return None;
        }
        let dst = vreg(*operands(t).first()?)?;
        Some(((b, i), dst))
    }))
}

fn find_vignette_mask_mul(
    code: &Code,
    desc_byte: i32,
    load_byte: i32,
    table: [Value; 2],
) -> Option<(Place, u8)> {
    let (_, intensity, _) =
        find_cb_load(code, desc_byte, "s_buffer_load_dword", load_byte, Some(table))?;
    code.insts().find_map(|(b, i, inst, t)| {
        if inst.name() != "v_mul_legacy_f32" {
            return None;
        }
        if !inst.reads.iter().any(|&(_, v)| v == intensity) {
            return None;
        }
        let ops = operands(t);
        let [dest, scale, _] = ops[..] else {
            return None;
        };
        scale.starts_with('s').then_some(((b, i), vreg(dest)?))
    })
}

fn find_bilateral_vignette(code: &Code) -> Result<(usize, usize, u8), &'static str> {
    let (_, _, table) = find_cb_load(code, 0x80, "s_buffer_load_dwordx2", 0, None)
        .ok_or("bilateral grid bloom load (+0x80, 0x00) not found")?;
    let ((b, i), reg) = find_vignette_mask_mul(code, 0x80, 0x2c, table)
        .ok_or("expected bilateral grid vignette mask multiply")?;
    Ok((b, i, reg))
}

fn find_bilateral_effects(code: &Code) -> Result<CompositeEffects, &'static str> {
    let (_, _, table) = find_cb_load_reg(code, 0x80, "s_buffer_load_dwordx2", 0, None)
        .ok_or("bilateral grid bloom load (+0x80, 0x00) not found")?;
    let dynamic_gradient = find_dynamic_gradient(code)?;
    let bloom_weight = find_clamped_fma_reading_pair(code, 0x80, 0, table)
        .ok_or("expected bilateral grid bloom weight v_fma_f32 clamp")?;
    Ok(CompositeEffects {
        dynamic_gradient,
        bloom_weight,
        bloom_vignette: None,
        lens_flare: None,
        local_exposure: None,
        scotopic_weight: None,
    })
}

fn find_composite_effects(code: &Code) -> Result<CompositeEffects, &'static str> {
    let (_, _, table) = find_cb_load(code, 0x540, "s_buffer_load_dword", 0x514, None)
        .ok_or("composite use_luts load (+0x540, 0x514) not found")?;
    let dynamic_gradient = find_dynamic_gradient(code)?;
    let bloom_weight = find_clamped_fma_reading_pair(code, 0x540, 0x50, table)
        .ok_or("expected composite bloom weight v_fma_f32 clamp")?;
    let bloom_vignette = find_vignette_mask_mul(code, 0x540, 0x26c, table);
    let lens_flare =
        find_cb_load_reg(code, 0x540, "s_buffer_load_dwordx2", 0x40, Some(table))
            .map(|(p, d, _)| (p, d));
    let local_exposure =
        find_cb_load_reg(code, 0x540, "s_buffer_load_dwordx4", 0x3c4, Some(table))
            .map(|(load, d, _)| LocalExposure {
                load,
                regs: [d, d + 1, d + 2],
            })
            .or_else(|| {
                find_cb_load_reg(code, 0x540, "s_buffer_load_dwordx4", 0x3c0, Some(table)).map(
                    |(load, d, _)| LocalExposure {
                        load,
                        regs: [d + 1, d + 2, d + 3],
                    },
                )
            });
    let scotopic_weight = find_clamped_fma_reading_pair(code, 0x540, 0x460, table);
    Ok(CompositeEffects {
        dynamic_gradient,
        bloom_weight,
        bloom_vignette,
        lens_flare,
        local_exposure,
        scotopic_weight,
    })
}

fn find_footage(code: &Code, layout_flags: u8, mode: u8) -> Result<Footage, &'static str> {
    let tex_set = layout_flags & 0x0f;
    let has_entity_mask = layout_flags & 0x10 != 0;
    let parse_vreg = |s: &str| s.strip_prefix('v').and_then(|n| n.parse::<u8>().ok());
    let mut phis: crate::det::HashMap<Value, Vec<Value>> = crate::det::HashMap::default();
    for block in &code.p.blocks {
        for phi in &block.phis {
            phis.insert(phi.value, phi.args.clone());
        }
    }
    let trace_copy = |mut v: Value| -> Value {
        for _ in 0..4 {
            let Some(&(db, di)) = code.defs.get(&v) else { break };
            let inst = &code.p.blocks[db].insts[di];
            if inst.name() == "v_mov_b32"
                && let Some(src) = operands(&code.text[db][di]).get(1).copied().and_then(parse_vreg)
                && let Some(sv) = inst.read(Reg::V(src))
            {
                v = sv;
            } else {
                break;
            }
        }
        v
    };
    let matches_luma = |v: Value, target: Value| -> bool {
        let mut stack = vec![(v, 0u8)];
        while let Some((cur, depth)) = stack.pop() {
            if cur == target {
                return true;
            }
            if depth >= 4 {
                continue;
            }
            let c2 = trace_copy(cur);
            if c2 == target {
                return true;
            }
            if let Some(args) = phis.get(&c2) {
                for &a in args {
                    stack.push((a, depth + 1));
                }
            }
        }
        false
    };

    let (mode_samplers, is_hdr_reg) = unique(code.insts().filter_map(|(b, i, inst, _)| {
        let (_, data) = s_load(inst, "s_buffer_load_dwordx4", 0x190)?;
        Some(((b, i), data))
    }))
    .ok_or("footage mode/samplers load (0x190) not found")?;

    let white_load = code
        .insts()
        .find_map(|(b, i, inst, _)| {
            s_load(inst, "s_buffer_load_dword", 0x1a8).map(|_| (b, i))
        })
        .ok_or("footage reference white load (0x1a8) not found")?;

    let blend_alpha = unique(code.p.blocks[0].insts.iter().enumerate().filter_map(|(i, inst)| {
        if inst.name() != "v_cmpx_ge_f32" {
            return None;
        }
        let ops = operands(&code.text[0][i]);
        let [_, src0, src1] = ops[..] else {
            return None;
        };
        if src0 != "0" {
            return None;
        }
        inst.read(Reg::V(parse_vreg(src1)?))
    }))
    .ok_or("footage blend alpha cmpx in BB0 not found")?;

    // Find BT.709 luma block (`0x3e59999a`=R, `0x3f372474`=G, `0x3d93a92a`=B) for exact RGB order.
    let mut luma_rgb = [None; 3];
    for (b, block) in code.p.blocks.iter().enumerate() {
        let mut found = [None; 3];
        for (i, inst) in block.insts.iter().enumerate() {
            let t = &code.text[b][i];
            let chan = if t.contains("0x3e59999a") {
                Some(0)
            } else if t.contains("0x3f372474") {
                Some(1)
            } else if t.contains("0x3d93a92a") {
                Some(2)
            } else {
                None
            };
            if let Some(c) = chan
                && let Some(src_reg) = operands(t).get(2).copied().and_then(parse_vreg)
            {
                found[c] = inst.read(Reg::V(src_reg));
            }
        }
        if found.iter().all(Option::is_some) {
            luma_rgb = found;
            break;
        }
    }
    let luma_rgb = [
        luma_rgb[0].ok_or("footage luma R constant not found")?,
        luma_rgb[1].ok_or("footage luma G constant not found")?,
        luma_rgb[2].ok_or("footage luma B constant not found")?,
    ];

    let gamma22 = if tex_set == 0 {
        let g22_load = unique(code.insts().filter_map(|(b, i, inst, _)| {
            let (_, data) = s_load(inst, "s_buffer_load_dword", 0x1b0)?;
            Some(((b, i), data))
        }))
        .ok_or("footage gamma22 load (0x1b0) not found")?;
        let g22_block = unique(code.p.blocks.iter().enumerate().filter_map(|(b, _)| {
            code.text[b].iter().any(|t| t.contains("0x3ee8ba2e")).then_some(b)
        }))
        .ok_or("footage gamma22 block (0x3ee8ba2e) not found")?;
        let mut exps = Vec::new();
        for (i, inst) in code.p.blocks[g22_block].insts.iter().enumerate() {
            if inst.name() != "v_exp_f32" {
                continue;
            }
            let ops = operands(&code.text[g22_block][i]);
            let [dst_s, src_s] = ops[..] else {
                return Err("unexpected footage gamma22 v_exp_f32");
            };
            let dst_reg = parse_vreg(dst_s).ok_or("gamma22 exp dst not vgpr")?;
            let mul_val = inst
                .read(Reg::V(parse_vreg(src_s).ok_or("gamma22 exp src not vgpr")?))
                .ok_or("gamma22 exp src value missing")?;
            let &(mb, mi) = code.defs.get(&mul_val).ok_or("gamma22 mul def missing")?;
            let mul_inst = &code.p.blocks[mb].insts[mi];
            let mul_ops = operands(&code.text[mb][mi]);
            let log_reg = mul_ops
                .get(2)
                .copied()
                .and_then(parse_vreg)
                .ok_or("gamma22 mul src2 not vgpr")?;
            let log_val = mul_inst
                .read(Reg::V(log_reg))
                .ok_or("gamma22 log value missing")?;
            let &(lb, li) = code.defs.get(&log_val).ok_or("gamma22 log def missing")?;
            let log_inst = &code.p.blocks[lb].insts[li];
            let pre_reg = operands(&code.text[lb][li])
                .get(1)
                .copied()
                .and_then(parse_vreg)
                .ok_or("gamma22 log src not vgpr")?;
            let pre_val = log_inst
                .read(Reg::V(pre_reg))
                .ok_or("gamma22 pre-log value missing")?;
            exps.push(((g22_block, i), dst_reg, pre_val));
        }
        let exps: [(Place, u8, Value); 3] = exps
            .try_into()
            .map_err(|_| "expected 3 v_exp_f32 in footage gamma22 block")?;
        Some((g22_load, exps))
    } else {
        None
    };

    let ictcp_scale = if tex_set == 4 {
        let mut scale_block = None;
        for (b, block) in code.p.blocks.iter().enumerate() {
            let muls: Vec<_> = block
                .insts
                .iter()
                .enumerate()
                .filter(|(_, inst)| inst.name() == "v_mul_legacy_f32")
                .collect();
            if block.insts.len() == 3 && muls.len() == 3 {
                let mut matched = [None; 3];
                for (i, inst) in muls {
                    let ops = operands(&code.text[b][i]);
                    let [dst_s, _s_scale, src_s] = ops[..] else { continue };
                    let (Some(dst_r), Some(src_r)) = (parse_vreg(dst_s), parse_vreg(src_s)) else {
                        continue;
                    };
                    let (Some(post_v), Some(pre_v)) = (inst.write(Reg::V(dst_r)), inst.read(Reg::V(src_r))) else {
                        continue;
                    };
                    for c in 0..3 {
                        if matches_luma(luma_rgb[c], post_v) {
                            matched[c] = Some(((b, i), dst_r, pre_v, post_v));
                        }
                    }
                }
                if matched.iter().all(Option::is_some) {
                    scale_block = Some(matched.map(|m| m.expect("checked")));
                    break;
                }
            }
        }
        let muls = scale_block.ok_or("footage ICtCp scale block not found")?;
        let last_place = muls
            .iter()
            .map(|m| m.0)
            .max_by_key(|p| p.1)
            .expect("3 muls");
        Some((last_place, muls.map(|(_, dst, pre, post)| (dst, pre, post))))
    } else {
        None
    };

    let inv_block = unique(code.insts().filter_map(|(b, _, inst, _)| {
        s_load(inst, "s_buffer_load_dwordx2", 0x138).map(|_| b)
    }))
    .ok_or("footage invert block (0x138) not found")?;

    let bg_rgb = unique(code.p.blocks[inv_block].insts.iter().enumerate().filter_map(|(i, inst)| {
        let Fields::Image { dmask: 0x7, .. } = inst.fields else {
            return None;
        };
        if inst.name() != "image_sample" {
            return None;
        }
        let dst = *operands(&code.text[inv_block][i]).first()?;
        let base = dst
            .strip_prefix("v[")
            .and_then(|s| s.split(':').next())
            .and_then(|n| n.parse::<u8>().ok())?;
        Some([
            inst.write(Reg::V(base))?,
            inst.write(Reg::V(base + 1))?,
            inst.write(Reg::V(base + 2))?,
        ])
    }))
    .ok_or("footage background sample not found")?;

    let mut fg_rgb = [None; 3];
    for (i, inst) in code.p.blocks[inv_block].insts.iter().enumerate() {
        if inst.name() != "v_cndmask_b32" {
            continue;
        }
        let ops = operands(&code.text[inv_block][i]);
        let [dst_s, _inv_s, orig_s, _cond] = ops[..] else { continue };
        let (Some(dst_r), Some(orig_r)) = (parse_vreg(dst_s), parse_vreg(orig_s)) else {
            continue;
        };
        let Some(dst_v) = inst.write(Reg::V(dst_r)) else { continue };
        let Some(orig_v) = inst.read(Reg::V(orig_r)) else { continue };
        // Trace `orig_v` (phi of BB8 luma / BB9 cndmask) to BB9 cndmask src0, then match luma_rgb[c].
        let mut chan = None;
        if let Some(args) = phis.get(&trace_copy(orig_v)) {
            for &a in args {
                if let Some(&(ab, ai)) = code.defs.get(&trace_copy(a)) {
                    let ainst = &code.p.blocks[ab].insts[ai];
                    if ainst.name() == "v_cndmask_b32"
                        && let Some(s0r) = operands(&code.text[ab][ai]).get(1).copied().and_then(parse_vreg)
                        && let Some(s0v) = ainst.read(Reg::V(s0r))
                    {
                        for c in 0..3 {
                            if matches_luma(luma_rgb[c], s0v) || matches_luma(s0v, luma_rgb[c]) {
                                chan = Some(c);
                            }
                        }
                    }
                }
            }
        }
        let c = chan.ok_or("footage invert cndmask channel could not be matched to luma RGB")?;
        if fg_rgb[c].is_some() {
            return Err("duplicate footage fg channel match");
        }
        fg_rgb[c] = Some(dst_v);
    }
    let fg_rgb = [
        fg_rgb[0].ok_or("footage fg R not found")?,
        fg_rgb[1].ok_or("footage fg G not found")?,
        fg_rgb[2].ok_or("footage fg B not found")?,
    ];

    let exp_place = unique(code.insts().filter_map(|(eb, ei, inst, _)| {
        matches!(inst.fields, Fields::Exp { target: 0, .. }).then_some((eb, ei))
    }))
    .ok_or("expected one color export 0 in footage shader")?;

    let (export, entity_mask) = if has_entity_mask {
        let (eb, ei) = exp_place;
        let mut blended = [None; 3];
        let mut first_place = None;
        for i in 0..ei {
            let inst = &code.p.blocks[eb].insts[i];
            if inst.name() != "v_cndmask_b32" {
                continue;
            }
            let ops = operands(&code.text[eb][i]);
            let [_, src0_s, src1_s, _] = ops[..] else { continue };
            let (Some(src0_r), Some(src1_r)) = (parse_vreg(src0_s), parse_vreg(src1_s)) else {
                continue;
            };
            let (Some(src0_v), Some(src1_v)) = (inst.read(Reg::V(src0_r)), inst.read(Reg::V(src1_r))) else {
                continue;
            };
            if let Some(c) = bg_rgb.iter().position(|&b| b == src0_v) {
                if first_place.is_none() {
                    first_place = Some((eb, i));
                }
                blended[c] = Some(src1_v);
            }
        }
        let first_place = first_place.ok_or("footage entity mask cndmasks not found")?;
        let blended = [
            blended[0].ok_or("footage entity mask R not found")?,
            blended[1].ok_or("footage entity mask G not found")?,
            blended[2].ok_or("footage entity mask B not found")?,
        ];
        (None, Some((first_place, blended)))
    } else {
        (Some(exp_place), None)
    };

    Ok(Footage {
        tex_set,
        mode,
        mode_samplers: (mode_samplers, is_hdr_reg),
        white_load,
        gamma22,
        ictcp_scale,
        blend_alpha,
        fg_rgb,
        bg_rgb,
        export,
        entity_mask,
    })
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
