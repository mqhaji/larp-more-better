# Native HDR & RenoDX Shader Pipeline (`shaders/hdr/`)

This directory holds the HLSL sources for the native HDR tone-mapping, SDR-effects bridge, and post-processing hooks integrated into `larp-shader` and `larp-gpu`.

For the full module layout and rebase/port playbook across upstream builds, see [docs/RENODX_PORTING.md](../../docs/RENODX_PORTING.md).

## 1. Architecture Overview

Rather than applying an inverse-tonemap pass at the final swapchain blit, tone mapping is baked directly into the engine's 64³ QuasiLog 3D LUT compute shaders and paired with a reversible SDR-effects bridge for post-LUT passes:

1. **LUT Baking (`lut_join.hlsl` → `hdr_lut_join.ll`)** — Hooks the 64³ QuasiLog tone-map LUT compute shaders (`LUT_BAKERS`). Scene-referred AP1 input goes through pre-tonemap grading (`tonemap_core.hlsli`: exposure, contrast, highlights, shadows, saturation, grade strength), the selected display renderer (`Vanilla`, `Vanilla+`, `PhotopicDRT`, `PsychoV-37`, or `SDR`), and target-gamut compression (`Auto / EDID`, `DCI-P3`, or `BT.2020`), then encodes into the SDR-effects transfer domain (`sdr_effects.hlsli`) so downstream post-LUT passes preserve HDR headroom without clipping.
2. **Composite & PostFX (`join.hlsl` → `hdr_join.ll`, `hdr_sdr_encode.ll`, `hdr_sdr_decode.ll`)** — Hooks the main composite (`PROGRAMS`), final output blits (`BLITS`), late composite (`LATE_COMPOSITES`), and local-exposure bilateral grid (`BILATERAL_GRIDS`). Controls bloom, lens flares, dynamic gradient, scotopic shift, vignette, and local-exposure shadow/highlight/detail contrast via live CBV parameters, then decodes from SDR-effects space to linear BT.2020 PQ for HDR10 output.
3. **Footage / Overlay Blends (`footage_join.hlsl` → `hdr_footage_join.ll`, `hdr_footage_ictcp.ll`)** — Decodes, blends, and re-encodes the 137 footage/overlay variants in `crates/larp-shader/src/emit/hdr_join/footage.rs` so SDR overlays and video-like blends remain well-behaved in HDR.
4. **UI, Blur, Calibration & Screenshots** — Hooks SDR UI blits (`UI_BLITS`), UI blur copies (`UI_BLURS` → `blur_join.hlsl`), the HDR calibration preview (`CALIBRATION` → `calibration_join.hlsl`), and HDR-to-SDR game screenshots (`SCREENSHOTS` → `screenshot_join.hlsl`).

### Live Constant Buffer (`b13, space50`)

All runtime hooks read a shared 36-dword root CBV defined in `config.hlsli` and populated per frame by `crates/larp-gpu/src/tonemap.rs` (`Field` enum). Live F10 overlay changes, launcher settings (`lmb.toml`), and dynamic multi-monitor EDID updates flow into this buffer without recompiling pipelines.

## 2. File Map

| File | Role |
| --- | --- |
| `config.hlsli` | Shared 36-dword `LarpHdrConfig` CBV layout (`b13, space50`) matching `larp_gpu::tonemap::Field`. |
| `tonemap_core.hlsli` | Dispatcher for tone mappers, pre-tonemap grading, gamut matrix handling, and diffuse-white / peak scaling. |
| `photopic_drt.hlsli` | PhotopicDRT display renderer (gamut-aware highlight rolloff, blowout, black floor). |
| `psychov.hlsli`, `psychov/test37.hlsli`, `psychov/radial37.hlsli` | PsychoV-37 display renderer. |
| `vanilla_plus.hlsli`, `aces.hlsli` | Vanilla+ shoulder extension and ACES/RRT helpers. |
| `sdr_effects.hlsli`, `quasilog.hlsli`, `color_spaces.hlsli` | Reversible SDR-effects bridge, QuasiLog shaper, and BT.709/DCI-P3/BT.2020/AP1/PQ conversions. |
| `*_join.hlsl`, `*_probe.hlsl` | Standalone probe entrypoints compiled by DXC into embeddable LLVM IR bodies under `crates/larp-shader/src/emit/join/`. |

## 3. Rebuilding Runtime Join IR (`.ll`)

`larp-shader` embeds pre-compiled DXIL LLVM IR fragments from `crates/larp-shader/src/emit/join/*.ll` and links them into translated guest shaders at shader-compile time.

Whenever **any** `.hlsl` or `.hlsli` file under `shaders/hdr/` changes, regenerate all 9 `.ll` files with:

```powershell
powershell -ExecutionPolicy Bypass -File tools/build-hdr-join.ps1
```

- Set `$env:DXC` if `dxc.exe` is not on `PATH` (DXC 1.9 or 1.10; compiled with `-T ps_6_0 -E main -HV 2021 -O3 -Gis`).
- The script rejects fast-math flags (`fast`), `alloca`, and `getelementptr` in emitted IR to keep `larp-shader` lowering deterministic.
- Every `.ll` file carries a `; src-fnv1a64: <digest>` header computed across all `.hlsl`/`.hlsli` sources. The unit test `join_ir_files_are_up_to_date_with_hlsl_sources` in `crates/larp-shader/src/emit/join.rs` fails automatically if HLSL sources are edited without regenerating the `.ll` files.
- `crates/larp-shader/src/emit/by_hash.rs` folds `hdr_join::digest()` into the shader cache key for every tag where `hdr_join::uses_join_ir(tag)` is true, so regenerating `.ll` files automatically invalidates stale cached pipelines.

## 4. Handling Emulator or Title Updates

Shader hooks are centralized in `crates/larp-shader/src/emit/hdr_join/`:

- `PROGRAMS` (12 composite variants), `BLITS` (2 output blits), `LUT_BAKERS` (2 compute LUT bakers), `UI_BLITS`, `CALIBRATION`, `SCREENSHOTS`, `UI_BLURS` (2), `LATE_COMPOSITES`, `BILATERAL_GRIDS`, and `footage::FOOTAGE` (137 variants in `crates/larp-shader/src/emit/hdr_join/footage.rs`).
- If a title update changes guest shader hashes, the F10 Display header reports a hook-health warning after 300 active HDR frames with zero LUT-baker hits (`tonemap::hook_health_warning`), making missing hooks immediately visible.
- To update hooks:
  1. Identify the new guest shader hashes for any affected pass family.
  2. Update the matching slice in `crates/larp-shader/src/emit/hdr_join/` (e.g. `mod.rs` or `footage.rs`) and verify `crates/larp-shader/src/emit/lower/hdr.rs` pattern expectations still match.
  3. Run `cargo test -p larp-shader` to verify IR linking, cache-tag digest coverage, and source staleness checks.

## 5. Verification Commands

```powershell
# Shader IR, staleness guard, and hook lowering tests
cargo test -p larp-shader

# GPU tonemap CBV layout, EDID/HDR metadata, and HDR screenshot tests
cargo test -p larp-gpu --lib tonemap::
cargo test -p larp-gpu --lib hdrshot::

# In-game F10 overlay & settings inbox tests
cargo test -p larp-ingame-ui
cargo test -p larp-hle --lib settings:: -- --test-threads=1

# Launcher library and GUI tests
cargo test --manifest-path launcher/Cargo.toml -p larp-launcher --lib -- --test-threads=1
cargo test --manifest-path launcher/Cargo.toml -p larp-launcher --bin larp-launcher
```
