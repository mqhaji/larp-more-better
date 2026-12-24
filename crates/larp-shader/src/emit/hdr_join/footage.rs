//! Footage blend shader table: `(blake3_hash, layout_flags, blend_mode)` sorted by hash.
//! `layout_flags`: bits 0..3 = texture layout (0..=4), bit 4 = entity-masked output.

use super::code::{Code, operands, s_load, unique};
use super::{Fields, Footage, Place, Reg, Value};

pub(super) const FOOTAGE: &[(u64, u8, u8)] = &[
    (0x007e_40d7_0587_a1b1, 0x04, 1),
    (0x0181_ff0a_1b0a_dbd7, 0x03, 4),
    (0x01fa_5b10_74b0_1cb5, 0x03, 1),
    (0x02f2_74e0_8d89_6d67, 0x01, 5),
    (0x0371_0110_445d_d3f0, 0x02, 23),
    (0x0488_901e_d30c_2d25, 0x02, 9),
    (0x07aa_b853_44f9_1b56, 0x02, 26),
    (0x07d0_9ef0_f23e_da72, 0x02, 24),
    (0x08b5_06b5_6d76_c1d4, 0x04, 15),
    (0x094e_02b2_ba47_565a, 0x02, 3),
    (0x0bad_1613_e415_5aca, 0x02, 2),
    (0x0c5a_ce3f_dbc4_3c6f, 0x02, 25),
    (0x0cda_dc33_b6fb_eb35, 0x01, 22),
    (0x1136_c06c_01cc_c8d2, 0x00, 1),
    (0x1b44_d533_f50d_4835, 0x00, 3),
    (0x1c59_1db9_3172_aa02, 0x04, 21),
    (0x233a_9426_95b3_a16d, 0x00, 15),
    (0x23c0_5049_9041_b44f, 0x01, 12),
    (0x243e_72cc_38ed_acd9, 0x04, 0),
    (0x24b9_25df_e700_331d, 0x02, 0),
    (0x25d2_404f_0ede_785f, 0x00, 0),
    (0x27d8_2d52_010d_7b1c, 0x00, 11),
    (0x27f7_7c42_79a3_1ead, 0x01, 6),
    (0x2aa0_6caf_cc9b_e3ea, 0x00, 8),
    (0x2bcf_98b4_8652_e35b, 0x00, 16),
    (0x2bd0_e023_2ddb_dbba, 0x04, 18),
    (0x303f_634b_db66_b653, 0x03, 26),
    (0x33f6_5d12_e28a_ab79, 0x04, 11),
    (0x35cd_5d17_870e_4f31, 0x00, 25),
    (0x3611_f5bf_2e53_a23c, 0x02, 20),
    (0x3a53_9f99_8fb5_bd97, 0x01, 24),
    (0x3a70_6a61_7e07_9d90, 0x03, 8),
    (0x3d46_c77e_d1fc_79c4, 0x04, 22),
    (0x427a_aa2f_e040_6a0f, 0x00, 17),
    (0x42a8_a4ec_55e6_de76, 0x04, 14),
    (0x438d_1406_9fe2_84a3, 0x00, 13),
    (0x4479_6931_6901_a209, 0x03, 22),
    (0x44c9_1386_11e1_541c, 0x03, 23),
    (0x4601_7ea7_90ed_462b, 0x01, 0),
    (0x46cb_8297_277a_177f, 0x00, 10),
    (0x46e2_b7ce_96f7_8e48, 0x10, 0),
    (0x4723_30ad_3116_5746, 0x01, 17),
    (0x472c_2b1f_c48e_32e3, 0x03, 11),
    (0x48c9_a7e3_88b1_2ac4, 0x03, 5),
    (0x49b3_486b_5151_72f4, 0x04, 7),
    (0x4f8a_ca5d_df82_daf6, 0x04, 4),
    (0x5067_e33d_c8ca_8120, 0x04, 26),
    (0x5214_cf55_2d1d_b684, 0x01, 1),
    (0x526b_113a_835e_d9ea, 0x02, 8),
    (0x5360_41fa_5801_b245, 0x00, 9),
    (0x5389_fd0e_b39b_7d0c, 0x00, 6),
    (0x5538_a24a_629c_4fdb, 0x00, 5),
    (0x5681_feea_dbda_b38b, 0x03, 16),
    (0x5891_2183_103a_4951, 0x01, 19),
    (0x5b53_e400_ff00_c55b, 0x04, 3),
    (0x5b66_81af_7072_d1b1, 0x04, 17),
    (0x5d98_b8bb_1734_b4a9, 0x00, 2),
    (0x5ee8_2d34_cf44_eb71, 0x01, 13),
    (0x62ea_706a_3042_a7f5, 0x01, 9),
    (0x6307_2f2b_3949_7197, 0x04, 19),
    (0x6aaf_4772_728f_4739, 0x02, 13),
    (0x6bdb_4eb6_9a83_d54f, 0x04, 25),
    (0x711f_df99_a662_5e1c, 0x04, 23),
    (0x75df_5906_9f8d_6a0f, 0x01, 15),
    (0x76f2_991e_eb51_010a, 0x03, 24),
    (0x7ac4_84b2_69b4_8741, 0x02, 7),
    (0x7af6_9964_aec4_6ab5, 0x03, 14),
    (0x7d2e_e2bb_ee71_ce75, 0x01, 11),
    (0x7da5_b354_cbc2_04ef, 0x04, 20),
    (0x7f8f_fd06_745f_5a03, 0x03, 18),
    (0x8029_2e42_ba94_7d8b, 0x01, 7),
    (0x83b7_b8f2_4ddd_d4da, 0x02, 11),
    (0x8dae_1156_2852_5b6a, 0x02, 15),
    (0x8ea2_e278_6d42_2167, 0x01, 4),
    (0x907c_a2d9_45bc_4418, 0x03, 10),
    (0x91a6_82a8_20e3_c128, 0x02, 1),
    (0x91aa_b1b7_bdd6_c1f3, 0x01, 3),
    (0x9321_d342_fcbe_447f, 0x01, 18),
    (0x9498_33c1_67a2_2fe4, 0x04, 13),
    (0x9b09_53fb_0b77_687c, 0x03, 2),
    (0x9b78_d661_7e4d_b70d, 0x03, 0),
    (0x9d08_9002_f646_775a, 0x02, 21),
    (0x9dfb_aed4_8d5f_f8b3, 0x00, 14),
    (0x9eb4_dd19_4d0d_237d, 0x04, 8),
    (0xa1d2_346e_94ef_39f2, 0x03, 19),
    (0xa280_94de_33bd_8404, 0x04, 12),
    (0xa2ae_758e_6085_fdc0, 0x03, 20),
    (0xa633_393a_1139_6254, 0x04, 24),
    (0xa6a5_9a08_2b64_2ca9, 0x00, 21),
    (0xa709_86e3_746e_e630, 0x00, 12),
    (0xa75a_1fb6_875d_b9bd, 0x02, 18),
    (0xa867_2fa5_1700_9d0a, 0x00, 18),
    (0xa8df_fa00_b7c9_6705, 0x03, 7),
    (0xa8f9_1d17_ab29_2cf3, 0x04, 16),
    (0xab4d_30e5_afee_8b4a, 0x03, 15),
    (0xabcb_0f95_07a6_d41b, 0x04, 6),
    (0xb142_06ea_33d3_480b, 0x02, 10),
    (0xb3b0_ef41_db9e_b581, 0x00, 26),
    (0xb41c_7861_d683_d949, 0x01, 21),
    (0xb4db_9830_8c63_f121, 0x02, 12),
    (0xb561_fe27_b6e1_2b7e, 0x02, 4),
    (0xb57f_2972_98fb_171f, 0x00, 19),
    (0xbb2a_dcb1_0664_6e45, 0x02, 22),
    (0xbf8c_43a2_30c5_fc71, 0x03, 6),
    (0xbfcb_76de_d358_bbdd, 0x02, 6),
    (0xc07c_a62f_39a1_6770, 0x00, 22),
    (0xc216_2df4_11b4_7c16, 0x01, 16),
    (0xc387_8e7e_ee5a_e6e5, 0x00, 0),
    (0xc45e_2d3a_bb11_d55e, 0x03, 13),
    (0xc7e5_45d7_fc81_bc15, 0x01, 23),
    (0xcb13_3ce2_4a97_23b1, 0x03, 21),
    (0xce54_d176_dbb5_1187, 0x03, 9),
    (0xce95_736d_bd76_c98e, 0x02, 14),
    (0xd2b6_da7d_02bd_1925, 0x01, 25),
    (0xd39e_e287_b59f_50ec, 0x01, 20),
    (0xd3d7_d120_d10d_4ce2, 0x03, 25),
    (0xd46e_36cf_4c37_bd3a, 0x00, 7),
    (0xd4e3_b8d4_c644_9c5f, 0x01, 8),
    (0xd4fa_c2b3_fa41_4fce, 0x00, 20),
    (0xd5bb_ca1d_04f0_c51b, 0x03, 3),
    (0xd731_20f9_de2c_6a9a, 0x02, 5),
    (0xda8a_0f5d_4e59_6d02, 0x04, 10),
    (0xdc75_aacd_ee00_949b, 0x01, 10),
    (0xdde8_6dea_c4a4_e595, 0x00, 4),
    (0xe1fc_199c_4ced_e67f, 0x02, 19),
    (0xe7ef_d3b0_67aa_6319, 0x02, 16),
    (0xeaa4_5030_82cf_5d84, 0x04, 5),
    (0xeba6_7f4b_e6ee_270c, 0x01, 2),
    (0xed64_e809_b8cf_4ec3, 0x00, 23),
    (0xee47_3255_7ba1_0a12, 0x01, 26),
    (0xefb0_123a_5316_1dac, 0x04, 9),
    (0xf36d_6338_7e0b_d72a, 0x03, 17),
    (0xf825_ad61_b5cb_bcbd, 0x04, 2),
    (0xf84b_231d_540e_6deb, 0x02, 17),
    (0xf876_7e34_ca0f_8ab2, 0x00, 24),
    (0xfaae_a52c_612f_153a, 0x01, 14),
    (0xfea2_7da1_835f_17f4, 0x03, 12),
];

pub(super) fn find_footage(code: &Code, layout_flags: u8, mode: u8) -> Result<Footage, &'static str> {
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

