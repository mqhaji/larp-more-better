# RenoDX Integration & Porting Guide

This document maps how the native RenoDX HDR tone-mapping, grading, SDR-effects bridge, and PostFX pipeline is organized in this repository and how to rebase or port it onto newer upstream builds of `larp-more-better`.

## 1. Architecture Overview (5 Layers)

1. **HLSL Shaders & Join IR** — Self-contained shader sources in `shaders/hdr/` compiled by `tools/build-hdr-join.ps1` into 9 embeddable DXIL LLVM IR fragments under `crates/larp-shader/src/emit/join/`.
2. **Shader Site Matchers & Scoped Lowering** — Guest shader hashes and GFX10 IR pattern matchers live in `crates/larp-shader/src/emit/hdr_join/`, and DXIL IR emission lives in `crates/larp-shader/src/emit/lower/hdr.rs`. All of these files are tracked as scoped sources in `crates/larp-shader/build.rs` and gated per shader hash in `crates/larp-shader/src/emit/by_hash.rs`.
3. **GPU Runtime & Live Constant Buffer** — `crates/larp-gpu/src/tonemap.rs` owns the 36-dword `b13, space50` CBV (`Field` enum), EDID/manual peak handling, vignette gating, and hook-health counters. `crates/larp-gpu/src/hdr.rs` handles swapchain HDR10 state, EDID luminance/primaries detection (gated on HDR10 colorspace), and LARP overlay brightness (`LARP_HDR_OVERLAY_NITS`, independent of RenoDX `UI Brightness`).
4. **Settings Schema & HLE Bridge** — Canonical setting definitions live in `crates/larp-game/src/settings.rs` and the mirrored `registry.rs` / `migration.rs` pairs. Runtime status notes, live kept-setting bridges, and reset pairs live in `crates/larp-hle/src/settings/renodx.rs`.
5. **F10 In-Game Overlay & Launcher UI** — RenoDX ordering, section headers, dimming rules, reset IDs, label formatting, and dependency badges live in `crates/larp-ingame-ui/src/renodx.rs` and `launcher/apps/larp-launcher/src/gui/renodx.rs`.

## 2. Rebase / Port Playbook

### Take Ours Wholesale

These files and directories are completely owned by the RenoDX integration and can normally be taken directly during a rebase or cherry-pick:

- `shaders/hdr/` (all `.hlsl`, `.hlsli`, and `README.md`)
- `tools/build-hdr-join.ps1`
- `crates/larp-shader/src/emit/join/*.ll` (9 generated files)
- `crates/larp-shader/src/emit/hdr_join/` (`mod.rs`, `code.rs`, `composite.rs`, `passes.rs`, `sdr_effects.rs`, `footage.rs`)
- `crates/larp-shader/src/emit/lower/hdr.rs`
- `crates/larp-gpu/src/tonemap.rs`
- `crates/larp-ingame-ui/src/renodx.rs`
- `crates/larp-hle/src/settings/renodx.rs`
- `launcher/apps/larp-launcher/src/gui/renodx.rs`
- `docs/RENODX_PORTING.md`
- `.github/workflows/ci.yml`
- `.github/workflows/release.yml`

### Thin Hooks to Re-Apply on Upstream Updates

When rebasing onto a newer upstream release, re-apply or carefully merge only these targeted hooks:

| File | Hook / Responsibility |
| --- | --- |
| `.gitattributes` | Pin LF line endings for `*.ll`, `hdr_join/*.rs`, `lower/hdr.rs`, and signed compat assets. |
| `crates/larp-shader/build.rs` | List `emit/lower/hdr.rs` and all 6 `emit/hdr_join/*.rs` files in `SCOPED_SOURCES` (not `DATA_SOURCES`). |
| `crates/larp-shader/src/emit/by_hash.rs` | Keep `scoped_gates()` in exact 1:1 order with `SCOPED_SOURCES`; fold `hdr_join::digest()` into cache keys when `hdr_join::uses_join_ir(tag)`. |
| `crates/larp-shader/src/emit/lower.rs` | Declare `mod hdr;`, store `hdr_sites`/`hdr_footage_on`, and call `hdr_lut_baker_prologue`, `hdr_before_inst`, `hdr_after_inst`, `finite_adds`, `finite_bloom`/`hdr_join`, and `hdr_export_rgb`. |
| `crates/larp-shader/src/emit/join.rs` | Include all 9 `join/*.ll` constants, `buf_base` raw-buffer offsets, and staleness test `join_ir_files_are_up_to_date_with_hlsl_sources`. |
| `crates/larp-shader/src/emit/host.rs` | Expose `b13, space50` layer constants when `hdr_join::active()`. |
| `crates/larp-gpu/src/hdr.rs` | HDR10 EDID guard, `LARP_HDR_OVERLAY_NITS` (separate from `UI Brightness`), and `hdr_join::set(...)` wiring. |
| `crates/larp-gpu/src/draw.rs`, `hdrshot.rs`, `sharpen.rs`, `overlay/ingame.rs` | Bind/update `tonemap` CBV, route HDR screenshot captures, and pass overlay brightness. |
| `crates/larp-game/src/settings.rs` | `Target::Hdr*` variants (including `HdrOverlayNits` outside RenoDX) and `SETTINGS` metadata. |
| `crates/larp-settings-core/src/{registry.rs,toml/migration.rs}` | Keep byte-identical with `launcher/crates/larp-settings-core/src/{registry.rs,toml/migration.rs}`. |
| `crates/larp-hle/src/settings.rs`, `overlay.rs`, `inbox.rs`, `lmb_config.rs`, `canonical.rs` | Declare `mod renodx;`, delegate `hdr_gamut_note`, `renodx_status`, `reset_hdr`, `saved_vignette_strength`, and `apply_live_kept` to `renodx::*`. |
| `crates/larp-ingame-ui/src/lib.rs`, `settings.rs`, `paint.rs`, `shell.rs`, `canon.rs`, `host.rs`, `input.rs` | Declare `pub mod renodx;`, re-export `DISPLAY_HDR_ORDER`, delegate `is_renodx`, `default_index`, `row_disabled_reason`, and `row_section_header` to `renodx::*`. |
| `launcher/apps/larp-launcher/src/gui.rs`, `gui/rows.rs`, `gui/paint.rs` | Declare `mod renodx;`, delegate `badge`, `disabled_by_dependency`, `section_header`, `reset_display_defaults`, and label formatters to `renodx::*`. |
| `launcher/crates/larp-settings/src/{lmb_config.rs,preset_io.rs}`, `launcher/apps/larp-launcher/src/migrate.rs` | `DisplayConfig` fields, defaults (`photopic_drt`, auto peak on, 203 nits), preset import/export, and legacy config migration/stripping. |

### Upstream Files Intentionally Removed

- `crates/larp-gpu/src/hdrauto.rs` (replaced by native LUT baking and `tonemap.rs`)
- Legacy `shaders/hdr/renodx/*` tree (replaced by clean-room `shaders/hdr/*.hlsli`)

## 3. Critical Invariants & Checks

- **`tests/sources.rs` invariants:** Every `.rs`/`.ll` file under `crates/larp-shader/src/` must appear in exactly one list in `build.rs`. `DATA_SOURCES` may only contain files loaded via `include!`/`include_str!` (never `mod`). Non-test translator files must not call `line!`, `file!`, `column!`, `track_caller`, `host::`, or `validator::`.
- **`scoped_gates` order:** `crates/larp-shader/src/emit/by_hash.rs::scoped_gates` must list the exact same paths in the exact same order as `SCOPED_SOURCES` in `crates/larp-shader/build.rs`.
- **Mirrored settings core:** `crates/larp-settings-core/src/registry.rs` and `launcher/crates/larp-settings-core/src/registry.rs` must remain byte-identical.
- **Line endings:** Keep LF line endings on files under `crates/larp-shader/src/` and `launcher/compat/`.
- **Join IR regeneration:** After editing any `.hlsl` or `.hlsli` file under `shaders/hdr/`, run `powershell -ExecutionPolicy Bypass -File tools/build-hdr-join.ps1`.
- **Opus include flags for `larp-hle` / `larp` builds:** Set `CFLAGS` with include paths for `third-party/opus-1.5.2/{celt,include,.,silk,silk/float,src}` (see `.github/workflows/release.yml`).

## 4. Verification Suite

```powershell
# Shader translator, source layout, scoped gates, and HLSL -> .ll staleness
cargo test -p larp-shader --test sources --test composite_sources
cargo test -p larp-shader --lib emit::by_hash::tests::scoped_gates
cargo test -p larp-shader --lib emit::join::tests::join_ir_files_are_up_to_date_with_hlsl_sources

# GPU HDR & tonemap runtime
cargo test -p larp-gpu --lib tonemap::
cargo test -p larp-gpu --lib hdr::

# In-game UI & HLE settings bridge (single-threaded for overlay tests)
cargo test -p larp-ingame-ui
cargo test -p larp-hle --lib settings::overlay::tests -- --test-threads=1

# Launcher settings & defaults
cargo test --manifest-path launcher/Cargo.toml -p larp-settings
cargo test --manifest-path launcher/Cargo.toml -p larp-launcher hdr_defaults_photopic_auto_peak_and_203_nits
```
