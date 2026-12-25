//! The title's G-buffer, watched while DLSS Ray Reconstruction is the
//! upscaler (`crate::dlss`): its guides (diffuse and specular albedo,
//! normals, roughness) come from the targets of the title's opaque deferred
//! pass. Ray reconstruction guide extraction.
//!
//! The set (`known-pipelines.bin`: 5,427 opaque deferred pipelines declare
//! it) is `[29, 28, 28, 28, 34, 28]` with depth: RGBA8 sRGB, RGBA8 x3,
//! RG16F, RGBA8. Read from its pixel shaders' translations:
//!
//! - 0 (sRGB): `base * (1 - metalness)`, the diffuse albedo.
//! - 1: red smoothness (`1 - roughness`); green, blue, alpha a 24-bit
//!   octahedral world normal, 12 bits a side, low byte in green.
//! - 2: `sqrt(1 - sqrt(1 - F0))` per channel: the specular albedo, encoded.
//! - 4 (RG16F): motion vectors; 3 and 5: no guide.
//!
//! Slots 0 to 2 go through [`crate::rrdecode`] before they are handed to
//! ray reconstruction.

use std::sync::Mutex;
use std::sync::atomic::{AtomicBool, AtomicU64, AtomicUsize, Ordering::{Acquire, Relaxed, Release}};

use crate::object::This;

// DXGI formats of the title's deferred pass.
const RGBA8_UNORM: u32 = 28;
const RGBA8_UNORM_SRGB: u32 = 29;
const RG16_FLOAT: u32 = 34;
/// The G-buffer's colour targets.
const COLOUR_TARGETS: usize = 6;
/// The slot of the motion vectors.
const MOTION_SLOT: usize = 4;
/// The slots the guides are read from: albedo, normals with smoothness,
/// specular.
const GUIDE_SLOTS: [usize; 3] = [0, 1, 2];

/// Frames a G-buffer seen stays good for the upscaling (its targets are the
/// same textures from frame to frame; this drops a set the title stopped
/// binding: a menu, a load).
pub(crate) const FRESH_FRAMES: u64 = 1;

/// Whether a render target set (eight colour formats, then depth's) is the
/// title's G-buffer: RGBA8 (sRGB or not) in slots 0 to 3 and 5, RG16F in
/// slot 4, nothing in 6 and 7, with depth. Its blended decal pipelines draw
/// into six RGBA8 targets instead.
pub(crate) fn is_gbuffer(formats: &[u32; 9]) -> bool {
    let rgba8 = |f: u32| f == RGBA8_UNORM || f == RGBA8_UNORM_SRGB;
    (0..COLOUR_TARGETS).all(|s| {
        if s == MOTION_SLOT {
            formats[s] == RG16_FLOAT
        } else {
            rgba8(formats[s])
        }
    }) && formats[COLOUR_TARGETS..8].iter().all(|&f| f == 0)
        && formats[8] != 0
}

fn is_fresh(seen: u64, now: u64) -> bool {
    now.saturating_sub(seen) <= FRESH_FRAMES
}

/// Whether a G-buffer seen at frame `seen` of `size` can guide an upscaling
/// at frame `now` of a `render`-sized scene.
pub(crate) fn usable(
    seen: u64,
    now: u64,
    size: [u32; 2],
    render: [u32; 2],
) -> Result<(), &'static str> {
    if !is_fresh(seen, now) {
        return Err("no G-buffer bound in the last frames");
    }
    if size[0] < render[0] || size[1] < render[1] {
        return Err("the G-buffer is smaller than the scene");
    }
    Ok(())
}

/// Each guide is read over the active render rectangle.
pub(crate) fn guides_cover(sizes: [Option<[u64; 2]>; 3], render: [u32; 2]) -> bool {
    sizes.into_iter().all(|size| {
        size.is_some_and(|[width, height]| width >= u64::from(render[0]) && height >= u64::from(render[1]))
    })
}

/// Binds are watched (ray reconstruction was asked for and can run).
static WATCHING: AtomicBool = AtomicBool::new(false);

pub(crate) fn watch(on: bool) {
    WATCHING.store(on, Relaxed);
}

/// Whether render target binds are to be shown to [`targets_bound`].
pub(crate) fn watching() -> bool {
    WATCHING.load(Relaxed)
}

/// The last G-buffer bound: the title resources in the guide slots, whether
/// the albedo target was bound sRGB, its size and the frame.
struct Seen {
    slots: [usize; 3],
    albedo_srgb: bool,
    size: [u32; 2],
    frame: u64,
    vectors: usize,
    depth: usize,
}

struct State {
    seen: Vec<Seen>,
    main_dispatch: Option<(usize, usize)>,
}

impl State {
    const fn new() -> Self {
        Self { seen: Vec::new(), main_dispatch: None }
    }
}

const KEPT: usize = 8;

static SEEN: Mutex<State> = Mutex::new(State::new());

fn is_main_pass(seen: &Seen, main_dispatch: Option<(usize, usize)>) -> bool {
    main_dispatch.is_some_and(|dispatch| pairs((seen.vectors, seen.depth), dispatch))
}

#[cfg(test)]
pub(crate) static WATCH_TEST_LOCK: Mutex<()> = Mutex::new(());

/// Render targets were bound (`crate::draw`): `formats` as [`is_gbuffer`]
/// takes them, `slots` the title's resources in the colour slots (0 where
/// none). Kept if they are the G-buffer.
pub(crate) fn targets_bound(formats: &[u32; 9], slots: &[usize; 8], depth: usize) {
    if !watching() || !is_gbuffer(formats) {
        return;
    }
    let Some(first) = crate::resource::host_resource(slots[0] as This) else {
        return;
    };
    // SAFETY: a live texture.
    let desc = unsafe { first.GetDesc() };
    let seen = Seen {
        slots: GUIDE_SLOTS.map(|s| slots[s]),
        albedo_srgb: formats[0] == RGBA8_UNORM_SRGB,
        size: [desc.Width as u32, desc.Height],
        frame: crate::frame::current(),
        vectors: slots[MOTION_SLOT],
        depth,
    };
    record_seen(seen, formats);
}

fn record_seen(seen: Seen, formats: &[u32; 9]) {
    let mut state = SEEN.lock().unwrap_or_else(|e| e.into_inner());
    if state.seen.is_empty() {
        tracing::info!(size = ?seen.size, ?formats, "DLSS Ray Reconstruction: the title's G-buffer found (its guides come from it)");
    }
    let main_dispatch = state.main_dispatch;
    let seen_is_main = is_main_pass(&seen, main_dispatch);
    let main_current = !seen_is_main
        && state
            .seen
            .iter()
            .any(|kept| is_main_pass(kept, main_dispatch) && seen.frame.saturating_sub(kept.frame) < REPLACED_AFTER);
    let larger_current = !seen_is_main
        && state.seen.iter().any(|kept| {
            (seen.size[0] < kept.size[0] || seen.size[1] < kept.size[1])
                && seen.frame.saturating_sub(kept.frame) < REPLACED_AFTER
        });
    if main_current {
        OTHER_VIEW_PASSED.fetch_add(1, Relaxed);
    } else if larger_current {
        SMALLER_PASSED.fetch_add(1, Relaxed);
    } else {
        GUIDE_TARGETS.store(seen.frame, seen.slots);
    }
    keep(&mut state.seen, seen, main_dispatch);
    publish(&state.seen);
}

fn area(size: [u32; 2]) -> u64 {
    u64::from(size[0]) * u64::from(size[1])
}

fn keep(all: &mut Vec<Seen>, seen: Seen, main_dispatch: Option<(usize, usize)>) {
    if let Some(at) = all
        .iter()
        .position(|s| s.size == seen.size && s.vectors == seen.vectors && s.depth == seen.depth)
    {
        all[at] = seen;
        return;
    }
    if all.len() >= KEPT
        && let Some((at, evicted)) = all
            .iter()
            .enumerate()
            .min_by_key(|(_, s)| (s.frame, is_main_pass(s, main_dispatch), area(s.size)))
    {
        let evicted_main = is_main_pass(evicted, main_dispatch);
        let seen_main = is_main_pass(&seen, main_dispatch);
        if evicted.frame == seen.frame
            && ((evicted_main && !seen_main) || (evicted_main == seen_main && area(evicted.size) > area(seen.size)))
        {
            return;
        }
        all.swap_remove(at);
    }
    all.push(seen);
}

/// Forgets the G-buffer seen: at the title's frame reset and when its upscaler context goes, the
/// targets are made again (a stale one kept ray reconstruction off).
pub(crate) fn clear() {
    let mut state = SEEN.lock().unwrap_or_else(|e| e.into_inner());
    GUIDE_TARGETS.clear();
    state.seen.clear();
    state.main_dispatch = None;
    publish(&state.seen);
}

fn pairs(seen: (usize, usize), dispatch: (usize, usize)) -> bool {
    let one = |seen: usize, named: usize| {
        seen != 0 && (seen == named || crate::resource::same_backing(seen as This, named as This))
    };
    one(seen.0, dispatch.0) && one(seen.1, dispatch.1)
}

#[derive(Clone, Copy)]
struct Sighting {
    frame: u64,
    size: [u32; 2],
    own: bool,
}

fn pick(seen: &[Sighting], now: u64, render: [u32; 2]) -> Result<usize, &'static str> {
    let fresh = |s: &Sighting| usable(s.frame, now, s.size, render).is_ok();
    let best = seen
        .iter()
        .enumerate()
        .filter(|(_, s)| s.own && fresh(s))
        .min_by_key(|(_, s)| (now.saturating_sub(s.frame), u64::from(s.size[0]) * u64::from(s.size[1])));
    if let Some((at, _)) = best {
        return Ok(at);
    }
    if seen.is_empty() {
        return Err("no G-buffer bound yet");
    }
    if let Some(s) = seen.iter().filter(|s| s.own).max_by_key(|s| s.frame) {
        return usable(s.frame, now, s.size, render).and(Err("no G-buffer bound in the last frames"));
    }
    seen.iter()
        .enumerate()
        .filter(|(_, s)| fresh(s))
        .min_by_key(|(_, s)| (now.saturating_sub(s.frame), std::cmp::Reverse(area(s.size))))
        .map(|(at, _)| at)
        .ok_or("no G-buffer pass wrote the dispatch's motion vectors and depth")
}

static NOT_OWN_TAKEN: AtomicU64 = AtomicU64::new(0);

fn not_own_taken(seen: (usize, usize), dispatch: (usize, usize), size: [u32; 2]) {
    let taken = NOT_OWN_TAKEN.fetch_add(1, Relaxed);
    if taken < 8 || taken % 4096 == 0 {
        tracing::warn!(
            seen_vectors = format_args!("{:#x}", seen.0),
            seen_depth = format_args!("{:#x}", seen.1),
            dispatch_vectors = format_args!("{:#x}", dispatch.0),
            dispatch_depth = format_args!("{:#x}", dispatch.1),
            ?size,
            taken = taken + 1,
            "DLSS Ray Reconstruction: no G-buffer pass wrote the dispatch's motion vectors and depth; the freshest \
             largest pass is taken"
        );
    }
}

struct PublishedTargets {
    frame: AtomicU64,
    slots: [AtomicUsize; 3],
}

impl PublishedTargets {
    const fn empty() -> Self {
        Self { frame: AtomicU64::new(0), slots: [const { AtomicUsize::new(0) }; 3] }
    }

    fn store(&self, frame: u64, slots: [usize; 3]) {
        for (target, resource) in self.slots.iter().zip(slots) {
            target.store(resource, Relaxed);
        }
        self.frame.store(frame, Release);
    }

    fn clear(&self) {
        self.store(0, [0; 3]);
    }

    fn slot_of(&self, resource: usize, now: u64) -> Option<usize> {
        let frame = self.frame.load(Acquire);
        if !is_fresh(frame, now) {
            return None;
        }
        self.slots.iter().position(|target| target.load(Relaxed) == resource)
    }
}

static GUIDE_TARGETS: PublishedTargets = PublishedTargets::empty();

/// The guide targets of every G-buffer in [`SEEN`], for [`guide_slot`] without its lock.
static KEPT_TARGETS: [PublishedTargets; KEPT] = [const { PublishedTargets::empty() }; KEPT];

/// Shows [`guide_slot`] the G-buffers kept. Called with [`SEEN`] locked.
fn publish(all: &[Seen]) {
    for (at, targets) in KEPT_TARGETS.iter().enumerate() {
        match all.get(at) {
            Some(seen) => targets.store(seen.frame, seen.slots),
            None => targets.clear(),
        }
    }
}

/// Guides of another fresh G-buffer than [`GUIDE_TARGETS`] that [`guide_slot`] knew.
static OTHER_PASS_GUIDES: AtomicU64 = AtomicU64::new(0);

/// Non-main G-buffer binds passed over for the paired main view's guides ([`targets_bound`]).
static OTHER_VIEW_PASSED: AtomicU64 = AtomicU64::new(0);

fn guide_slot_at(resource: usize, now: u64) -> Option<usize> {
    if resource == 0 || !watching() {
        return None;
    }
    GUIDE_TARGETS.slot_of(resource, now).or_else(|| {
        let slot = KEPT_TARGETS.iter().find_map(|targets| targets.slot_of(resource, now))?;
        let known = OTHER_PASS_GUIDES.fetch_add(1, Relaxed) + 1;
        if known.is_power_of_two() {
            tracing::info!(slot, known, "DLSS Ray Reconstruction: a guide of another fresh G-buffer pass is kept");
        }
        Some(slot)
    })
}

/// The guide slot title resource `resource` is bound to in a fresh G-buffer kept, while binds are watched.
pub(crate) fn guide_slot(resource: usize) -> Option<usize> {
    guide_slot_at(resource, crate::frame::current())
}

/// Whether a title entry taking a guide target to the undefined layout keeps the host layout: no discard flag
/// and host memory of its own, so ray reconstruction still samples the guide written this frame.
pub(crate) fn keeps_guide_layout(layout: [u32; 2], flags: u32, guide: bool, pooled: bool, aliased: bool) -> bool {
    const UNDEFINED: u32 = u32::MAX;
    const DISCARD: u32 = 1;
    guide && !pooled && !aliased && flags & DISCARD == 0 && layout[0] != UNDEFINED && layout[1] == UNDEFINED
}

static GUIDES_PLANNED: AtomicU64 = AtomicU64::new(u64::MAX);

pub(crate) fn guides_planned() {
    GUIDES_PLANNED.store(crate::frame::current(), Relaxed);
}

static GUIDE_DISCARDS: AtomicU64 = AtomicU64::new(0);

/// Logs, rate limited, a title entry taking the target of guide `slot` to the undefined layout.
pub(crate) fn guide_discarded(slot: usize, layout: [u32; 2], kept: bool, list: u64) {
    let seen = GUIDE_DISCARDS.fetch_add(1, Relaxed);
    if seen < 8 || seen % 4096 == 0 {
        let frame = crate::frame::current();
        tracing::info!(
            slot,
            ?layout,
            kept,
            list,
            frame,
            planned_this_frame = GUIDES_PLANNED.load(Relaxed) == frame,
            seen = seen + 1,
            "DLSS Ray Reconstruction: the title took a guide target to the undefined layout"
        );
    }
}

static GUIDE_DISCARD_FLAGS: AtomicU64 = AtomicU64::new(0);

/// Logs, rate limited, if the title ever sets `DISCARD` (`flags & 1 != 0`) on a guide slot (`0..=2`).
pub(crate) fn guide_discard_flagged(slot: usize, layout: [u32; 2], flags: u32, list: u64) {
    let seen = GUIDE_DISCARD_FLAGS.fetch_add(1, Relaxed) + 1;
    if seen <= 8 || seen.is_power_of_two() {
        let frame = crate::frame::current();
        tracing::info!(
            slot,
            ?layout,
            flags = format_args!("{flags:#x}"),
            list,
            frame,
            seen,
            "DLSS Ray Reconstruction: title barrier carried DISCARD flag on guide slot"
        );
    }
}

/// Frames the largest G-buffer seen is kept over smaller ones ([`targets_bound`]).
const REPLACED_AFTER: u64 = 2;

/// Smaller G-buffer binds passed over for the scene's own ([`targets_bound`]).
static SMALLER_PASSED: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);

/// The G-buffer targets the guides come from.
pub(crate) struct Guides {
    /// Title resources: albedo, normals with smoothness, specular.
    pub targets: [This; 3],
    /// The albedo target was bound sRGB (read through an sRGB view).
    pub albedo_srgb: bool,
}

/// The guides for a `render`-sized scene; why not if there are none.
pub(crate) fn guides(render: [u32; 2], vectors: usize, depth: usize) -> Result<Guides, &'static str> {
    let mut state = SEEN.lock().unwrap_or_else(|e| e.into_inner());
    let sightings: Vec<Sighting> = state
        .seen
        .iter()
        .map(|s| Sighting {
            frame: s.frame,
            size: s.size,
            own: pairs((s.vectors, s.depth), (vectors, depth)),
        })
        .collect();
    let at = pick(&sightings, crate::frame::current(), render)?;
    let own = sightings[at].own;
    let (seen_frame, seen_slots, albedo_srgb, seen_vectors, seen_depth, seen_size) = {
        let seen = &state.seen[at];
        (seen.frame, seen.slots, seen.albedo_srgb, seen.vectors, seen.depth, seen.size)
    };
    if !own {
        not_own_taken((seen_vectors, seen_depth), (vectors, depth), seen_size);
    }
    let targets = seen_slots.map(|s| s as This);
    if targets.iter().any(|&t| !crate::resource::is_resource(t)) {
        return Err("a G-buffer target of a guide is gone");
    }
    if own {
        state.main_dispatch = Some((vectors, depth));
    }
    GUIDE_TARGETS.store(seen_frame, seen_slots);
    Ok(Guides {
        targets,
        albedo_srgb,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_guide_must_cover_both_render_dimensions() {
        let render = [2560, 1440];
        let full = Some([2560, 1440]);
        assert!(guides_cover([full; 3], render));
        assert!(!guides_cover([full, Some([2559, 1440]), full], render));
        assert!(!guides_cover([full, full, Some([2560, 1439])], render));
        assert!(!guides_cover([full, full, None], render));
    }

    #[test]
    fn the_gbuffer_is_recognised() {
        let mut f = [29, 28, 28, 28, 34, 28, 0, 0, 45];
        assert!(is_gbuffer(&f));
        f[0] = 28;
        assert!(is_gbuffer(&f));
        // Without depth, a seventh target, RG16F last, the decals' six
        // RGBA8, the lit scene's targets: not it.
        assert!(!is_gbuffer(&[29, 28, 28, 28, 34, 28, 0, 0, 0]));
        assert!(!is_gbuffer(&[29, 28, 28, 28, 34, 28, 28, 0, 45]));
        assert!(!is_gbuffer(&[28, 28, 28, 28, 28, 34, 0, 0, 45]));
        assert!(!is_gbuffer(&[29, 28, 28, 28, 28, 28, 0, 0, 45]));
        assert!(!is_gbuffer(&[10, 42, 0, 0, 0, 0, 0, 0, 45]));
    }

    #[test]
    fn only_a_guide_with_memory_of_its_own_keeps_its_layout_over_a_title_undefined_entry() {
        let undefined = u32::MAX;
        assert!(keeps_guide_layout([1, undefined], 0, true, false, false));
        assert!(keeps_guide_layout([2, undefined], 0, true, false, false));
        assert!(!keeps_guide_layout([1, undefined], 1, true, false, false));
        assert!(!keeps_guide_layout([1, undefined], 0, false, false, false));
        assert!(!keeps_guide_layout([1, undefined], 0, true, true, false));
        assert!(!keeps_guide_layout([1, undefined], 0, true, false, true));
        assert!(!keeps_guide_layout([undefined, undefined], 0, true, false, false));
        assert!(!keeps_guide_layout([undefined, 2], 0, true, false, false));
        assert!(!keeps_guide_layout([1, 2], 0, true, false, false));
    }

    #[test]
    fn a_gbuffer_guides_while_fresh_and_large_enough() {
        assert!(usable(100, 100, [1707, 960], [1707, 960]).is_ok());
        assert!(usable(100, 100 + FRESH_FRAMES, [2560, 1440], [1707, 960]).is_ok());
        assert!(usable(100, 101 + FRESH_FRAMES, [2560, 1440], [1707, 960]).is_err());
        assert!(usable(100, 100, [1280, 720], [1707, 960]).is_err());
    }

    #[test]
    fn a_pass_pairs_only_by_the_dispatchs_vectors_and_depth() {
        assert!(pairs((0x40, 0x80), (0x40, 0x80)));
        assert!(!pairs((0x40, 0x81), (0x40, 0x80)));
        assert!(!pairs((0x41, 0x80), (0x40, 0x80)));
        assert!(!pairs((0x41, 0x81), (0x40, 0x80)));
        assert!(!pairs((0, 0x80), (0, 0x80)));
    }

    #[test]
    fn a_placed_view_of_the_depth_target_pairs_as_own_either_way() {
        const D32_FLOAT: u32 = 40;
        const R32_FLOAT: u32 = 41;
        const TARGET: u32 = 0x1;
        const DEPTH: u32 = 0x2;
        let size = [64, 48];
        let memory = [(); 3].map(|()| crate::resource::Memory::zeroed(1 << 16, 1 << 16).expect("title memory"));
        let [vectors_at, depth_at, other_at] = memory.each_ref().map(crate::resource::Memory::address);
        let vectors = crate::resource::texture_at_address_for_test(vectors_at, RG16_FLOAT, TARGET, size);
        let depth = crate::resource::texture_at_address_for_test(depth_at, D32_FLOAT, DEPTH, size);
        let other = crate::resource::texture_at_address_for_test(other_at, D32_FLOAT, DEPTH, size);
        let vectors_view = crate::resource::placed_view_for_test(vectors_at, RG16_FLOAT, size) as usize;
        let depth_view = crate::resource::placed_view_for_test(depth_at, R32_FLOAT, size) as usize;
        let smaller_view = crate::resource::placed_view_for_test(depth_at, R32_FLOAT, [32, 48]) as usize;
        let (vectors, depth, other) = (vectors as usize, depth as usize, other as usize);

        assert!(crate::resource::alias_of(depth_view as This).is_none());
        assert!(pairs((vectors, depth), (vectors, depth_view)));
        assert!(pairs((vectors, depth_view), (vectors, depth)));
        assert!(pairs((vectors, depth), (vectors_view, depth_view)));
        assert!(pairs((vectors_view, depth_view), (vectors, depth)));
        assert!(!pairs((vectors, other), (vectors, depth_view)));
        assert!(!pairs((vectors, depth), (vectors, smaller_view)));
        assert!(!pairs((depth, depth), (vectors, depth_view)));

        let render = [64, 48];
        let sighting = |frame, seen: (usize, usize)| Sighting { frame, size, own: pairs(seen, (vectors, depth_view)) };
        let scene = sighting(100, (vectors, depth));
        let mirror = sighting(100, (vectors, other));
        assert!(scene.own && !mirror.own);
        assert_eq!(pick(&[mirror, scene], 100, render), Ok(1));

        for title in [vectors, depth, other] {
            crate::resource::release_paging_test_texture(title as This);
        }
        memory.into_iter().for_each(std::mem::forget);
    }

    #[test]
    fn an_own_pass_beats_a_newer_or_larger_pass_that_is_not_own() {
        let render = [1707, 960];
        let at = |frame, size, own| Sighting { frame, size, own };
        assert_eq!(pick(&[at(100, [2560, 1440], false), at(100, [1707, 960], true)], 100, render), Ok(1));
        assert_eq!(pick(&[at(100, [3840, 2160], false), at(100, [2560, 1440], true)], 100, render), Ok(1));
        assert_eq!(pick(&[at(99, [2560, 1440], true), at(100, [2560, 1440], false)], 100, render), Ok(0));
        assert_eq!(pick(&[at(100, [2560, 1440], false), at(99, [1707, 960], true), at(100, [512, 512], false)], 100, render), Ok(1));
    }

    #[test]
    fn without_any_own_pass_the_freshest_largest_fitting_pass_is_taken() {
        let render = [1707, 960];
        let at = |frame, size, own| Sighting { frame, size, own };
        let probe = at(100, [512, 512], false);
        let mirror = at(100, [1707, 960], false);
        let resolve = at(100, [2560, 1440], false);
        let last = at(99, [3840, 2160], false);
        assert_eq!(pick(&[probe, mirror, resolve, last], 100, render), Ok(2));
        assert_eq!(pick(&[probe, last], 100, render), Ok(1));
        assert!(pick(&[probe], 100, render).is_err());
        assert!(pick(&[at(98, [2560, 1440], false)], 100, render).is_err());
        assert!(pick(&[resolve, at(98, [2560, 1440], true)], 100, render).is_err());
        assert!(pick(&[resolve, at(100, [1280, 720], true)], 100, render).is_err());
    }

    #[test]
    fn a_dispatch_takes_only_a_fresh_pass_of_its_own_vectors_and_depth() {
        let render = [1707, 960];
        let at = |frame, size, own| Sighting { frame, size, own };
        let mirror = at(100, [2560, 1440], false);
        let scene = at(100, [2560, 1440], true);
        let probe = at(100, [512, 512], false);
        assert_eq!(pick(&[mirror, scene, probe], 100, render), Ok(1));
        assert!(pick(&[], 100, render).is_err());
        assert_eq!(pick(&[at(99, [2560, 1440], true), at(100, [1707, 960], true)], 100, render), Ok(1));
        assert_eq!(pick(&[at(100, [2560, 1440], true), at(100, [1707, 960], true)], 100, render), Ok(1));
        assert_eq!(pick(&[at(100 - FRESH_FRAMES, [1707, 960], true)], 100, render), Ok(0));
        assert!(pick(&[at(99 - FRESH_FRAMES, [1707, 960], true)], 100, render).is_err());
        assert!(pick(&[at(100, [1280, 720], true)], 100, render).is_err());
    }

    fn pass(frame: u64, size: [u32; 2], vectors: usize) -> Seen {
        Seen { slots: [vectors + 1, vectors + 2, vectors + 3], albedo_srgb: true, size, frame, vectors, depth: vectors + 4 }
    }

    #[test]
    fn smaller_passes_of_the_same_frame_never_evict_the_scenes_gbuffer() {
        let mut all = Vec::new();
        keep(&mut all, pass(100, [2560, 1440], 0x1000), None);
        for probe in 0..2 * KEPT {
            keep(&mut all, pass(100, [512 + 64 * probe as u32, 512], 0x2000 + 0x10 * probe), None);
        }
        assert_eq!(all.len(), KEPT);
        assert!(all.iter().any(|s| s.vectors == 0x1000 && s.size == [2560, 1440]));
        assert!(!all.iter().any(|s| s.vectors == 0x2000));

        keep(&mut all, pass(100, [64, 64], 0x4000), None);
        assert!(!all.iter().any(|s| s.vectors == 0x4000));
        assert!(all.iter().any(|s| s.vectors == 0x1000));

        keep(&mut all, pass(100, [2560, 1440], 0x1000), None);
        assert_eq!(all.len(), KEPT);
        assert_eq!(all.iter().filter(|s| s.vectors == 0x1000).count(), 1);
    }

    #[test]
    fn a_newer_frame_evicts_the_oldest_then_the_smallest_pass() {
        let mut all = Vec::new();
        keep(&mut all, pass(99, [2560, 1440], 0x1000), None);
        for probe in 1..KEPT {
            keep(&mut all, pass(100, [512, 512], 0x2000 + 0x10 * probe), None);
        }
        keep(&mut all, pass(101, [256, 256], 0x3000), None);
        assert!(!all.iter().any(|s| s.vectors == 0x1000));
        assert!(all.iter().any(|s| s.vectors == 0x3000));

        let mut all = Vec::new();
        for probe in 0..KEPT {
            keep(&mut all, pass(100, [256 + 64 * probe as u32, 256], 0x2000 + 0x10 * probe), None);
        }
        keep(&mut all, pass(100, [2560, 1440], 0x1000), None);
        assert!(all.iter().any(|s| s.vectors == 0x1000));
        assert!(!all.iter().any(|s| s.vectors == 0x2000));
        assert_eq!(all.len(), KEPT);
    }

    #[test]
    fn mirror_or_door_view_cannot_evict_main_pass_in_keep() {
        let main = Some((0x1000, 0x1004));
        let mut all = Vec::new();
        keep(&mut all, pass(100, [1920, 1080], 0x1000), main);
        for extra in 0..2 * KEPT {
            keep(&mut all, pass(100, [2560 + 64 * extra as u32, 1440], 0x2000 + 0x10 * extra), main);
        }
        assert_eq!(all.len(), KEPT);
        assert!(all.iter().any(|s| s.vectors == 0x1000), "main pass stays kept");
        assert!(!all.iter().any(|s| s.vectors == 0x2000), "oldest non-main pass is evicted");

        // Equal-size non-main pass on the same frame cannot displace main either.
        let mut all = Vec::new();
        keep(&mut all, pass(100, [1920, 1080], 0x1000), main);
        for extra in 1..KEPT {
            keep(&mut all, pass(100, [1920, 1080], 0x2000 + 0x10 * extra), main);
        }
        keep(&mut all, pass(100, [1920, 1080], 0x3000), main);
        assert!(all.iter().any(|s| s.vectors == 0x1000), "main pass resists equal-size eviction");

        // A main pass can evict a larger non-main pass on the same frame.
        let mut all = Vec::new();
        for extra in 0..KEPT {
            keep(&mut all, pass(100, [3840, 2160], 0x2000 + 0x10 * extra), main);
        }
        keep(&mut all, pass(100, [1920, 1080], 0x1000), main);
        assert!(all.iter().any(|s| s.vectors == 0x1000), "main pass evicts larger non-main pass");
        assert!(!all.iter().any(|s| s.vectors == 0x2000));
    }

    #[test]
    fn all_fresh_gbuffers_are_protected_and_stale_ones_expire() {
        let _watch = WATCH_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        clear();
        watch(true);
        let now = 500;
        let main = pass(now, [2560, 1440], 0x1000);
        let mirror = pass(now, [2560, 1440], 0x2000);
        let main_slot1 = main.slots[1];
        let mirror_slot1 = mirror.slots[1];
        GUIDE_TARGETS.store(main.frame, main.slots);
        publish(&[main, mirror]);

        assert_eq!(guide_slot_at(main_slot1, now), Some(1));
        assert_eq!(guide_slot_at(mirror_slot1, now), Some(1));
        assert_eq!(guide_slot_at(main_slot1, now + FRESH_FRAMES), Some(1));
        assert_eq!(guide_slot_at(mirror_slot1, now + FRESH_FRAMES), Some(1));
        assert_eq!(guide_slot_at(main_slot1, now + FRESH_FRAMES + 1), None);
        assert_eq!(guide_slot_at(mirror_slot1, now + FRESH_FRAMES + 1), None);

        watch(false);
        clear();
        assert_eq!(guide_slot_at(main_slot1, now), None);
        assert_eq!(guide_slot_at(mirror_slot1, now), None);
    }

    #[test]
    fn mirror_or_door_view_does_not_displace_main_guide_targets() {
        const D32_FLOAT: u32 = 40;
        const TARGET: u32 = 0x1;
        const DEPTH: u32 = 0x2;
        let _watch = WATCH_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        clear();
        watch(true);

        let mut memories = Vec::new();
        let mut resources = Vec::new();
        let mut make = |format: u32, flags: u32, size: [u32; 2]| -> usize {
            let mem = crate::resource::Memory::zeroed(1 << 16, 1 << 16).expect("title memory");
            let addr = mem.address();
            let tex = crate::resource::texture_at_address_for_test(addr, format, flags, size) as usize;
            memories.push(mem);
            resources.push(tex);
            tex
        };
        let mut make_set = |size: [u32; 2]| -> ([usize; 8], usize) {
            let mut slots = [0usize; 8];
            slots[0] = make(RGBA8_UNORM_SRGB, TARGET, size);
            slots[1] = make(RGBA8_UNORM, TARGET, size);
            slots[2] = make(RGBA8_UNORM, TARGET, size);
            slots[4] = make(RG16_FLOAT, TARGET, size);
            let depth = make(D32_FLOAT, DEPTH, size);
            (slots, depth)
        };

        let formats = [29, 28, 28, 28, 34, 28, 0, 0, 45];
        let (main_slots, main_depth) = make_set([64, 48]);
        let (mirror_slots, mirror_depth) = make_set([64, 48]);
        let (larger_slots, larger_depth) = make_set([96, 64]);
        let make_seen = |s: &[usize; 8], depth: usize, size: [u32; 2]| Seen {
            slots: [s[0], s[1], s[2]],
            albedo_srgb: true,
            size,
            frame: crate::frame::current(),
            vectors: s[MOTION_SLOT],
            depth,
        };

        // Before the first guides() dispatch establishes main_dispatch, both fresh passes are still protected.
        record_seen(make_seen(&main_slots, main_depth, [64, 48]), &formats);
        record_seen(make_seen(&mirror_slots, mirror_depth, [64, 48]), &formats);
        assert_eq!(guide_slot(main_slots[1]), Some(1), "main view protected via KEPT_TARGETS before first dispatch");
        assert_eq!(guide_slot(mirror_slots[1]), Some(1), "mirror view protected before first dispatch");

        // After guides() pairs the main view, mirror/door views must not displace GUIDE_TARGETS.
        let picked = guides([64, 48], main_slots[MOTION_SLOT], main_depth);
        assert!(picked.is_ok(), "main pass guides resolve");

        record_seen(make_seen(&mirror_slots, mirror_depth, [64, 48]), &formats);
        record_seen(make_seen(&larger_slots, larger_depth, [96, 64]), &formats);

        let now = crate::frame::current();
        assert_eq!(GUIDE_TARGETS.slot_of(main_slots[1], now), Some(1), "main view keeps GUIDE_TARGETS");
        assert_eq!(GUIDE_TARGETS.slot_of(mirror_slots[1], now), None, "same-size mirror does not displace GUIDE_TARGETS");
        assert_eq!(GUIDE_TARGETS.slot_of(larger_slots[1], now), None, "larger view does not displace GUIDE_TARGETS");
        assert_eq!(guide_slot(main_slots[1]), Some(1));
        assert_eq!(guide_slot(mirror_slots[1]), Some(1));
        assert_eq!(guide_slot(larger_slots[1]), Some(1));

        watch(false);
        clear();
        for title in resources {
            crate::resource::release_paging_test_texture(title as This);
        }
        memories.into_iter().for_each(std::mem::forget);
    }
}
