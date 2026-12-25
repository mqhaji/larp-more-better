//! Depth-pyramid bypass for `CS_DistanceWindowEmissivesCulling` (`a1f6cdf8874960a9`).
//! That pass partitions distant window volumes using four depth-pyramid samples,
//! which can falsely cull entire visible facades at distance. Zeroing the finite
//! depth sample uses the far plane (reverse-Z) on both the main and complementary
//! paths so they stay disjoint while leaving frustum, clip positions, and hardware
//! raster depth testing intact.

use super::{Bin, Lower, V};

pub(in crate::emit) const WINDOW_CULL: u64 = 0xa1f6_cdf8_8749_60a9;

impl Lower<'_> {
    pub(super) fn bypass_window_cull_depth(&mut self, f: V, offset: usize) -> V {
        if matches!(offset, 0xd00 | 0xe74) && super::super::by_hash::current_hash() == WINDOW_CULL {
            let zero = self.s.m.f32(0.0f32.to_bits());
            self.s.m.bin(self.cur, Bin::Mul, f, zero)
        } else {
            f
        }
    }
}
