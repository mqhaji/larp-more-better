use crate::settings::{Canon, SettingId};

const HDR_PEAK_CANON: Canon = Canon { section: "display", key: "hdr_peak_nits", tokens: SettingId::HdrPeak.spec().options };
const HDR_PAPER_WHITE_CANON: Canon = Canon { section: "display", key: "hdr_paper_white", tokens: SettingId::HdrPaperWhite.spec().options };
const HDR_OVERLAY_NITS_CANON: Canon = Canon { section: "display", key: "hdr_overlay_nits", tokens: SettingId::HdrOverlayNits.spec().options };
const HDR_UI_NITS_CANON: Canon = Canon { section: "display", key: "hdr_ui_nits", tokens: SettingId::HdrUiNits.spec().options };
const HDR_GAMUT_TARGET_CANON: Canon = Canon { section: "display", key: "hdr_gamut_target", tokens: &["auto", "dci_p3", "bt2020"] };
const HDR_EXPOSURE_TOKENS: &[&str] = &[
    "0", "1", "2", "3", "4", "5", "6", "7", "8", "9",
    "10", "11", "12", "13", "14", "15", "16", "17", "18", "19",
    "20", "21", "22", "23", "24", "25", "26", "27", "28", "29",
    "30", "31", "32", "33", "34", "35", "36", "37", "38", "39",
    "40", "41", "42", "43", "44", "45", "46", "47", "48", "49",
    "50", "51", "52", "53", "54", "55", "56", "57", "58", "59",
    "60", "61", "62", "63", "64", "65", "66", "67", "68", "69",
    "70", "71", "72", "73", "74", "75", "76", "77", "78", "79",
    "80", "81", "82", "83", "84", "85", "86", "87", "88", "89",
    "90", "91", "92", "93", "94", "95", "96", "97", "98", "99",
    "100", "101", "102", "103", "104", "105", "106", "107", "108", "109",
    "110", "111", "112", "113", "114", "115", "116", "117", "118", "119",
    "120", "121", "122", "123", "124", "125", "126", "127", "128", "129",
    "130", "131", "132", "133", "134", "135", "136", "137", "138", "139",
    "140", "141", "142", "143", "144", "145", "146", "147", "148", "149",
    "150", "151", "152", "153", "154", "155", "156", "157", "158", "159",
    "160", "161", "162", "163", "164", "165", "166", "167", "168", "169",
    "170", "171", "172", "173", "174", "175", "176", "177", "178", "179",
    "180", "181", "182", "183", "184", "185", "186", "187", "188", "189",
    "190", "191", "192", "193", "194", "195", "196", "197", "198", "199",
    "200",
];
const HDR_EXPOSURE_CANON: Canon = Canon { section: "display", key: "hdr_exposure", tokens: HDR_EXPOSURE_TOKENS };
const HDR_HIGHLIGHTS_CANON: Canon = Canon { section: "display", key: "hdr_highlights", tokens: SettingId::HdrHighlights.spec().options };
const HDR_SHADOWS_CANON: Canon = Canon { section: "display", key: "hdr_shadows", tokens: SettingId::HdrShadows.spec().options };
const HDR_CONTRAST_CANON: Canon = Canon { section: "display", key: "hdr_contrast", tokens: SettingId::HdrContrast.spec().options };
const HDR_SATURATION_CANON: Canon = Canon { section: "display", key: "hdr_saturation", tokens: SettingId::HdrSaturation.spec().options };
const HDR_BLOWOUT_CANON: Canon = Canon { section: "display", key: "hdr_blowout", tokens: SettingId::HdrBlowout.spec().options };
const HDR_BLACK_FLOOR_CANON: Canon = Canon { section: "display", key: "hdr_black_floor", tokens: SettingId::HdrBlackFloor.spec().options };
const HDR_GRADE_STRENGTH_CANON: Canon = Canon { section: "display", key: "hdr_grade_strength", tokens: SettingId::HdrGradeStrength.spec().options };
const HDR_SCOTOPIC_SHIFT_CANON: Canon = Canon { section: "display", key: "hdr_scotopic_shift", tokens: SettingId::HdrScotopicShift.spec().options };
const HDR_LOCAL_EXP_SHADOW_CANON: Canon = Canon { section: "display", key: "hdr_local_exposure_shadow", tokens: SettingId::HdrLocalExposureShadow.spec().options };
const HDR_LOCAL_EXP_HIGHLIGHT_CANON: Canon = Canon { section: "display", key: "hdr_local_exposure_highlight", tokens: SettingId::HdrLocalExposureHighlight.spec().options };
const HDR_LOCAL_EXP_DETAIL_CANON: Canon = Canon { section: "display", key: "hdr_local_exposure_detail", tokens: SettingId::HdrLocalExposureDetail.spec().options };
const HDR_BLOOM_CANON: Canon = Canon { section: "display", key: "hdr_bloom", tokens: SettingId::HdrBloom.spec().options };
const HDR_LENS_FLARES_CANON: Canon = Canon { section: "display", key: "hdr_lens_flares", tokens: SettingId::HdrLensFlares.spec().options };
const HDR_DYNAMIC_GRADIENT_CANON: Canon = Canon { section: "display", key: "hdr_dynamic_gradient", tokens: SettingId::HdrDynamicGradient.spec().options };
const HDR_VIGNETTE_CANON: Canon = Canon { section: "display", key: "hdr_vignette", tokens: SettingId::HdrVignette.spec().options };

pub(crate) const fn of(id: SettingId) -> Option<&'static Canon> {
    match id {
        SettingId::Upscaler => Some(&Canon { section: "graphics", key: "upscaler", tokens: &["dlss", "fsr", "xess", "off", "dlss", "dittosr"] }),
        SettingId::UpscaleQuality => Some(&Canon { section: "graphics", key: "upscaler_mode", tokens: &["perf", "balanced", "quality", "ultra-quality", "native", "ultra-perf"] }),
        SettingId::DlssPreset => Some(&Canon { section: "graphics", key: "dlss_preset", tokens: &["default", "j", "k", "l", "m"] }),
        SettingId::RayReconstruction => Some(&Canon { section: "graphics", key: "ray_reconstruction", tokens: &["off", "on"] }),
        SettingId::RrMode => Some(&Canon { section: "graphics", key: "rr_mode", tokens: &["default", "native", "quality", "balanced", "perf", "ultra-perf"] }),
        SettingId::FrameGen => Some(&Canon { section: "graphics", key: "fg_multiplier", tokens: &["off", "2x", "3x", "4x", "5x", "6x"] }),
        SettingId::Reflex => Some(&Canon { section: "graphics", key: "latency_mode", tokens: &["off", "reflex", "reflex_boost", "frame_warp"] }),
        SettingId::RtQuality => Some(&Canon { section: "graphics", key: "rt_ultra", tokens: &["off", "crisp", "max", "auto", "raw", "rr"] }),
        SettingId::Refresh => Some(&Canon { section: "display", key: "frame_rate", tokens: &["0", "30", "40", "60", "120", "240"] }),
        SettingId::Hdr => Some(&Canon { section: "display", key: "hdr", tokens: &["off", "on"] }),
        SettingId::HdrPeak => Some(&HDR_PEAK_CANON),
        SettingId::Sharpening => Some(&Canon { section: "graphics", key: "sharpening", tokens: &["0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1"] }),
        SettingId::TextureDetail => Some(&Canon { section: "graphics", key: "texture_detail", tokens: &["full", "1 level down", "2 levels down"] }),
        SettingId::MotionBlur => Some(&Canon { section: "graphics", key: "motion_blur", tokens: &["off", "on", "on", "on", "on", "on", "on"] }),
        SettingId::PerfHud => Some(&Canon { section: "ui", key: "perf_overlay", tokens: &["off", "mini", "medium"] }),
        SettingId::Prompts => Some(&Canon { section: "controls", key: "prompts", tokens: &["auto", "xbox", "playstation", "keys", "steam"] }),
        SettingId::ReduceMotion => Some(&Canon { section: "ui", key: "reduce_motion", tokens: &["off", "on"] }),
        SettingId::BootHint => Some(&Canon { section: "ui", key: "boot_hint", tokens: &["off", "on"] }),
        SettingId::PadChord => Some(&Canon { section: "ui", key: "pad_chord", tokens: &["off", "on"] }),
        SettingId::FrameWarp => Some(&Canon { section: "graphics", key: "latency_mode", tokens: &["reflex", "frame_warp"] }),
        SettingId::DlssNr => Some(&Canon { section: "graphics", key: "dlss_nr", tokens: &["off", "on"] }),
        SettingId::HdrPaperWhite => Some(&HDR_PAPER_WHITE_CANON),
        SettingId::HdrOverlayNits => Some(&HDR_OVERLAY_NITS_CANON),
        SettingId::HdrUiNits => Some(&HDR_UI_NITS_CANON),
        SettingId::KbmEnabled => Some(&Canon { section: "controls", key: "kbm_enabled", tokens: &["off", "on"] }),
        SettingId::KeyboardDriving => Some(&Canon { section: "controls", key: "keyboard_driving", tokens: &["off", "on"] }),
        SettingId::HeatHaze => Some(&Canon { section: "graphics", key: "heatwave", tokens: &["off", "on"] }),
        SettingId::DepthOfField => Some(&Canon { section: "graphics", key: "depth_of_field", tokens: &["off", "on"] }),
        SettingId::Vignette => Some(&Canon { section: "graphics", key: "vignette", tokens: &["off", "on"] }),
        SettingId::Resolution => Some(&Canon { section: "display", key: "resolution", tokens: &["match_monitor", "5120x2160", "3840x2160", "5120x1440", "3840x1600", "3440x1440", "2560x1600", "2560x1440", "2560x1080", "1920x1200", "1920x1080", "1664x936", "1280x720"] }),
        SettingId::Vsync => Some(&Canon { section: "display", key: "vsync", tokens: &["off", "on"] }),
        SettingId::RtGiUltra => Some(&Canon { section: "graphics", key: "rt_gi_ultra", tokens: &["off", "on"] }),
        SettingId::ControlPreset => Some(&Canon { section: "controls", key: "preset", tokens: &["default", "vodka", "classic", "custom"] }),
        SettingId::FirstPerson => Some(&Canon { section: "controls", key: "first_person", tokens: &["off", "on"] }),
        SettingId::TouchpadMap => Some(&Canon { section: "controls", key: "ds_touchpad_map", tokens: &["off", "on"] }),
        SettingId::PadFirstPerson => Some(&Canon { section: "controls", key: "pad_first_person", tokens: &["off", "square_dpad_down", "stick_clicks", "steam_grip"] }),
        SettingId::WindowMode => Some(&Canon { section: "display", key: "window_mode", tokens: &["borderless", "fullscreen", "windowed"] }),
        SettingId::SharpenMode => Some(&Canon { section: "graphics", key: "sharpen_mode", tokens: &["nis", "cas"] }),
        SettingId::DsTriggers => Some(&Canon { section: "controls", key: "ds_triggers", tokens: &["off", "on"] }),
        SettingId::DsHaptics => Some(&Canon { section: "controls", key: "ds_haptics", tokens: &["off", "on"] }),
        SettingId::DsPs5Feel => Some(&Canon { section: "controls", key: "ds_ps5_feel", tokens: &["auto", "on", "off"] }),
        SettingId::Achievements => Some(&Canon { section: "achievements", key: "enabled", tokens: &["off", "on"] }),
        SettingId::AimVignette => Some(&Canon { section: "graphics", key: "aim_vignette", tokens: &["off", "on"] }),
        SettingId::PerfOverlayStyle => Some(&Canon { section: "ui", key: "perf_overlay_style", tokens: &["modern", "classic"] }),
        SettingId::PerfCorner => Some(&Canon { section: "ui", key: "panel_corner", tokens: &["top-right", "top-center", "top-left", "bottom-right", "bottom-left"] }),
        SettingId::ShaderToast => Some(&Canon { section: "ui", key: "shader_toast", tokens: &["off", "on"] }),
        SettingId::WeatherFix => Some(&Canon { section: "graphics", key: "weather_fix", tokens: &["off", "on"] }),
        SettingId::RainFix => Some(&Canon { section: "graphics", key: "rain_fix", tokens: &["off", "on"] }),
        SettingId::FirstPersonFov => Some(&Canon { section: "controls", key: "first_person_fov", tokens: &["0", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120"] }),
        SettingId::MixedInput => Some(&Canon { section: "controls", key: "mixed_input", tokens: &["off", "on"] }),
        SettingId::FgCamera => Some(&Canon { section: "graphics", key: "fg_camera", tokens: &["projection", "synced", "real"] }),
        SettingId::StreamlineFg => Some(&Canon { section: "graphics", key: "fg_backend", tokens: &["auto", "off", "dlss_streamline", "dlss_ngx", "fsr", "xess", "mvfg"] }),
        SettingId::TextureBias => Some(&Canon { section: "graphics", key: "texture_bias", tokens: &["auto", "0", "0.25", "0.5", "0.75", "1", "1.25", "1.5", "2"] }),
        SettingId::ViewDistance => Some(&Canon { section: "graphics", key: "view_distance", tokens: &["0.75", "1", "1.25", "1.5"] }),
        SettingId::SoftShadows => Some(&Canon { section: "graphics", key: "soft_shadows", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::LodScale => Some(&Canon { section: "graphics", key: "lod_scale", tokens: &["default", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::Aniso16 => Some(&Canon { section: "graphics", key: "aniso_16", tokens: &["off", "on"] }),
        SettingId::HairTileShadows => Some(&Canon { section: "graphics", key: "hair_tile_shadows", tokens: &["off", "on"] }),
        SettingId::TreeTessellation => Some(&Canon { section: "graphics", key: "tree_tessellation", tokens: &["off", "on"] }),
        SettingId::RrRtBlend => Some(&Canon { section: "graphics", key: "rr_rt_blend", tokens: &["off"] }),
        SettingId::DirectionalShadowQuality => Some(&Canon { section: "graphics", key: "directional_shadow_quality", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::LocalShadowQuality => Some(&Canon { section: "graphics", key: "local_shadow_quality", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::VolumetricsQuality => Some(&Canon { section: "graphics", key: "volumetrics_quality", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::ReflectionQuality => Some(&Canon { section: "graphics", key: "reflection_quality", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::WaterQuality => Some(&Canon { section: "graphics", key: "water_quality", tokens: &["default", "low", "medium", "high", "ultra"] }),
        SettingId::CardBudget => Some(&Canon { section: "graphics", key: "card_budget", tokens: &["0", "4096", "6144", "8192", "10240", "12288"] }),
        SettingId::ScalingMode => Some(&Canon { section: "graphics", key: "scaling_mode", tokens: &["default", "1/1", "1/2", "2/3", "3/4", "4/5", "5/6", "7/8", "9/10", "11/12", "14/15", "29/30"] }),
        SettingId::Taa => Some(&Canon { section: "graphics", key: "taa", tokens: &["default", "0", "1", "2"] }),
        SettingId::Gamma => Some(&Canon { section: "display", key: "gamma", tokens: &["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30"] }),
        SettingId::StreamBudget => Some(&Canon { section: "graphics", key: "stream_budget", tokens: &["0", "2000", "3000", "4000", "5000", "6000"] }),
        SettingId::MotionBlurLimit => Some(&Canon { section: "graphics", key: "motion_blur_limit", tokens: &["4", "8", "12", "16", "24", "32"] }),
        SettingId::FramePacing => Some(&Canon { section: "display", key: "frame_pacing", tokens: &["manual", "auto_vrr"] }),
        SettingId::NoTearing => Some(&Canon { section: "display", key: "no_tearing", tokens: &["off", "on"] }),
        SettingId::SyncInterval => Some(&Canon { section: "display", key: "sync_interval", tokens: &["0", "1", "2", "3", "4"] }),
        SettingId::BackgroundFps => Some(&Canon { section: "display", key: "background_fps", tokens: &["0", "10", "15", "20", "30", "40", "45", "60", "90", "120", "144", "165", "240"] }),
        SettingId::HdrPeakAuto => Some(&Canon { section: "display", key: "hdr_peak_auto", tokens: &["off", "on"] }),
        SettingId::HdrTonemap => Some(&Canon { section: "display", key: "hdr_tonemap", tokens: &["vanilla", "vanilla_plus", "photopic_drt", "psychov", "sdr"] }),
        SettingId::DsHapticsGain => Some(&Canon { section: "controls", key: "ds_haptics_gain", tokens: &["-12", "-11", "-10", "-9", "-8", "-7", "-6", "-5", "-4", "-3", "-2", "-1", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"] }),
        SettingId::DsTriggerStrength => Some(&Canon { section: "controls", key: "ds_trigger_strength", tokens: &["0", "5", "10", "15", "20", "25", "30", "35", "40", "45", "50", "55", "60", "65", "70", "75", "80", "85", "90", "95", "100"] }),
        SettingId::DsTriggerRumble => Some(&Canon { section: "controls", key: "ds_trigger_rumble", tokens: &["off", "on"] }),
        SettingId::DsSpeaker => Some(&Canon { section: "controls", key: "ds_speaker", tokens: &["off", "on"] }),
        SettingId::DsSpeakerGain => Some(&Canon { section: "controls", key: "ds_speaker_gain", tokens: &["-12", "-11", "-10", "-9", "-8", "-7", "-6", "-5", "-4", "-3", "-2", "-1", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"] }),
        SettingId::DsPoliceRadio => Some(&Canon { section: "controls", key: "ds_police_radio", tokens: &["off", "on"] }),
        SettingId::DsLightbar => Some(&Canon { section: "controls", key: "ds_lightbar", tokens: &["off", "on"] }),
        SettingId::HudSpecs => Some(&Canon { section: "ui", key: "hud_specs", tokens: &["off", "on"] }),
        SettingId::DlssNrIntensity => Some(&Canon { section: "graphics", key: "dlss_nr_intensity", tokens: &["0", "5", "10", "15", "20", "25", "30", "35", "40", "45", "50", "55", "60", "65", "70", "75", "80", "85", "90", "95", "100"] }),
        SettingId::DlssNrStructure => Some(&Canon { section: "graphics", key: "dlss_nr_structure", tokens: &["0", "5", "10", "15", "20", "25", "30", "35", "40", "45", "50", "55", "60", "65", "70", "75", "80", "85", "90", "95", "100"] }),
        SettingId::DlssNrTone => Some(&Canon { section: "graphics", key: "dlss_nr_tone", tokens: &["0", "5", "10", "15", "20", "25", "30", "35", "40", "45", "50", "55", "60", "65", "70", "75", "80", "85", "90", "95", "100"] }),
        SettingId::DlssNrSkin => Some(&Canon { section: "graphics", key: "dlss_nr_skin", tokens: &["0", "5", "10", "15", "20", "25", "30", "35", "40", "45", "50", "55", "60", "65", "70", "75", "80", "85", "90", "95", "100"] }),
        SettingId::DlssNrBuild => Some(&Canon { section: "graphics", key: "dlss_nr_build", tokens: &["auto", "fp8", "fp16"] }),
        SettingId::FrameWarpWithFg => Some(&Canon { section: "graphics", key: "frame_warp_with_fg", tokens: &["off", "on"] }),
        SettingId::MfgUnlocker => Some(&Canon { section: "graphics", key: "mfg_unlocker", tokens: &["auto", "off"] }),
        SettingId::WaterDisturberOrder => Some(&Canon { section: "graphics", key: "water_disturber_order", tokens: &["off", "on"] }),
        SettingId::RawAmbientLightingQuality => Some(&Canon { section: "raw_block", key: "ambient_lighting_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawDesiredFps => Some(&Canon { section: "raw_block", key: "desired_fps", tokens: &["", "30", "40", "60"] }),
        SettingId::RawGlobalIlluminationQuality => Some(&Canon { section: "raw_block", key: "global_illumination_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawGraphicsQualityPreset => Some(&Canon { section: "raw_block", key: "graphics_quality_preset", tokens: &["", "0", "1", "2", "3"] }),
        SettingId::RawLightingQuality => Some(&Canon { section: "raw_block", key: "lighting_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawMirrorQuality => Some(&Canon { section: "raw_block", key: "mirror_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawParticleQuality => Some(&Canon { section: "raw_block", key: "particle_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawSubsurfaceScatterQuality => Some(&Canon { section: "raw_block", key: "subsurface_scatter_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawTessellation => Some(&Canon { section: "raw_block", key: "tessellation", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawTextureQuality => Some(&Canon { section: "raw_block", key: "texture_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawAsyncComputeEnabled => Some(&Canon { section: "raw_block", key: "async_compute_enabled", tokens: &["", "off", "on"] }),
        SettingId::RawAlphaTransmission => Some(&Canon { section: "raw_block", key: "alpha_transmission", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawBvhQuality => Some(&Canon { section: "raw_block", key: "bvh_quality", tokens: &["", "low", "medium", "high", "ultra", "ultra+"] }),
        SettingId::RawDamageModelsEnabled => Some(&Canon { section: "raw_block", key: "damage_models_enabled", tokens: &["", "off", "on"] }),
        SettingId::RawDecalQuality => Some(&Canon { section: "raw_block", key: "decal_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawDecorationResolutionShift => Some(&Canon { section: "raw_block", key: "decoration_resolution_shift", tokens: &["", "0", "1", "2", "3"] }),
        SettingId::RawDeepsurfaceQuality => Some(&Canon { section: "raw_block", key: "deepsurface_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawDirectionalScreenSpaceShadowQuality => Some(&Canon { section: "raw_block", key: "directional_screen_space_shadow_quality", tokens: &["", "0", "1", "2", "3"] }),
        SettingId::RawFurDisplayQuality => Some(&Canon { section: "raw_block", key: "fur_display_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawGrassLod => Some(&Canon { section: "raw_block", key: "grass_lod", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawHairGpuMemoryBudget => Some(&Canon { section: "raw_block", key: "hair_gpu_memory_budget", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawHairSimulationQuality => Some(&Canon { section: "raw_block", key: "hair_simulation_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawTexLodScaleGlobal => Some(&Canon { section: "raw_block", key: "tex_lod_scale_global", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleMatHigh => Some(&Canon { section: "raw_block", key: "tex_lod_scale_mat_high", tokens: &["", "0.0625", "0.125", "0.1875", "0.25", "0.375", "0.5", "1"] }),
        SettingId::RawTexLodScaleMatMed => Some(&Canon { section: "raw_block", key: "tex_lod_scale_mat_med", tokens: &["", "0.125", "0.25", "0.375", "0.5", "0.75", "1", "2"] }),
        SettingId::RawTexLodScaleMatLow => Some(&Canon { section: "raw_block", key: "tex_lod_scale_mat_low", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleBuildings => Some(&Canon { section: "raw_block", key: "tex_lod_scale_buildings", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleObjects => Some(&Canon { section: "raw_block", key: "tex_lod_scale_objects", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleHd => Some(&Canon { section: "raw_block", key: "tex_lod_scale_hd", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleOrphanHd => Some(&Canon { section: "raw_block", key: "tex_lod_scale_orphan_hd", tokens: &["", "0.25", "0.5", "0.75", "1", "1.5", "2", "4"] }),
        SettingId::RawTexLodScaleLod => Some(&Canon { section: "raw_block", key: "tex_lod_scale_lod", tokens: &["", "0.5", "1", "1.5", "2", "3", "4", "8"] }),
        SettingId::RawTexLodScaleSlod1 => Some(&Canon { section: "raw_block", key: "tex_lod_scale_slod1", tokens: &["", "1", "2", "3", "4", "6", "8", "16"] }),
        SettingId::RawTexLodScaleSlod2 => Some(&Canon { section: "raw_block", key: "tex_lod_scale_slod2", tokens: &["", "2", "4", "6", "8", "12", "16", "32"] }),
        SettingId::RawTexLodScaleSlod3 => Some(&Canon { section: "raw_block", key: "tex_lod_scale_slod3", tokens: &["", "4", "8", "12", "16", "24", "32", "64"] }),
        SettingId::RawTexLodScaleSlod4 => Some(&Canon { section: "raw_block", key: "tex_lod_scale_slod4", tokens: &["", "8", "16", "24", "32", "48", "64", "128"] }),
        SettingId::RawSmallCullThreshold => Some(&Canon { section: "raw_block", key: "small_cull_threshold", tokens: &["", "0", "0.5", "1", "2", "4"] }),
        SettingId::RawMaxTexUpgradesPerFrame => Some(&Canon { section: "raw_block", key: "max_tex_upgrades_per_frame", tokens: &["", "1", "2", "5", "10", "20", "40"] }),
        SettingId::RawTextureStreamingQuality => Some(&Canon { section: "raw_block", key: "texture_streaming_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawLensFlaresScreenResDivExponent => Some(&Canon { section: "raw_block", key: "lens_flares_screen_res_div_exponent", tokens: &["", "0", "1", "2", "3", "4"] }),
        SettingId::RawParticleLightingQuality => Some(&Canon { section: "raw_block", key: "particle_lighting_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawPedMaxTextureQuality => Some(&Canon { section: "raw_block", key: "ped_max_texture_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawPedPropMaxTextureQuality => Some(&Canon { section: "raw_block", key: "ped_prop_max_texture_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawPomQuality => Some(&Canon { section: "raw_block", key: "pom_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawRtDirectionalShadows => Some(&Canon { section: "raw_block", key: "rt_directional_shadows", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawRtLocalShadows => Some(&Canon { section: "raw_block", key: "rt_local_shadows", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawRtLodLightShadows => Some(&Canon { section: "raw_block", key: "rt_lod_light_shadows", tokens: &["", "off", "on"] }),
        SettingId::RawRtDynamicShadows => Some(&Canon { section: "raw_block", key: "rt_dynamic_shadows", tokens: &["", "off", "on"] }),
        SettingId::RawShadowAlphaShadowQuality => Some(&Canon { section: "raw_block", key: "shadow_alpha_shadow_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawShadowAlphaTintedShadows => Some(&Canon { section: "raw_block", key: "shadow_alpha_tinted_shadows", tokens: &["", "off", "on"] }),
        SettingId::RawShadowGrassShadows => Some(&Canon { section: "raw_block", key: "shadow_grass_shadows", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawShadowLongShadows => Some(&Canon { section: "raw_block", key: "shadow_long_shadows", tokens: &["", "off", "on"] }),
        SettingId::RawShadowParticleShadows => Some(&Canon { section: "raw_block", key: "shadow_particle_shadows", tokens: &["", "off", "on"] }),
        SettingId::RawSharpenIntensity => Some(&Canon { section: "raw_block", key: "sharpen_intensity", tokens: &["", "0", "0.25", "0.5", "0.75", "1", "1.25", "1.5", "2"] }),
        SettingId::RawSsroSampleCount => Some(&Canon { section: "raw_block", key: "ssro_sample_count", tokens: &["", "1", "2", "4", "8"] }),
        SettingId::RawTransferQueuesEnabled => Some(&Canon { section: "raw_block", key: "transfer_queues_enabled", tokens: &["", "off", "on"] }),
        SettingId::RawTreeQuality => Some(&Canon { section: "raw_block", key: "tree_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawImposterQuality => Some(&Canon { section: "raw_block", key: "imposter_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawVehicleLodBias => Some(&Canon { section: "raw_block", key: "vehicle_lod_bias", tokens: &["", "-1", "-0.5", "0", "0.5", "1"] }),
        SettingId::RawVehicleMaxTextureQuality => Some(&Canon { section: "raw_block", key: "vehicle_max_texture_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawVehicleHdCount => Some(&Canon { section: "raw_block", key: "vehicle_hd_count", tokens: &["", "0", "1", "2", "3", "4", "6", "8"] }),
        SettingId::RawVolumetricsLightingQuality => Some(&Canon { section: "raw_block", key: "volumetrics_lighting_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawVolumetricsRaymarchQuality => Some(&Canon { section: "raw_block", key: "volumetrics_raymarch_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawVolumetricsRaymarchResolutionUnclamped => Some(&Canon { section: "raw_block", key: "volumetrics_raymarch_resolution_unclamped", tokens: &["", "off", "on"] }),
        SettingId::RawWaterLightingQuality => Some(&Canon { section: "raw_block", key: "water_lighting_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawWaterReflectionResX => Some(&Canon { section: "raw_block", key: "water_reflection_res_x", tokens: &["", "256", "512", "1024", "2048"] }),
        SettingId::RawWaterReflectionResY => Some(&Canon { section: "raw_block", key: "water_reflection_res_y", tokens: &["", "128", "256", "512", "1024"] }),
        SettingId::RawWaterReflectionSsr => Some(&Canon { section: "raw_block", key: "water_reflection_ssr", tokens: &["", "off", "on"] }),
        SettingId::RawWaterSimulationQuality => Some(&Canon { section: "raw_block", key: "water_simulation_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawWaterSurfaceWaveSimQuality => Some(&Canon { section: "raw_block", key: "water_surface_wave_sim_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawWaterTessellationQuality => Some(&Canon { section: "raw_block", key: "water_tessellation_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawWeaponMaxTextureQuality => Some(&Canon { section: "raw_block", key: "weapon_max_texture_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawWorldHeightShadowQuality => Some(&Canon { section: "raw_block", key: "world_height_shadow_quality", tokens: &["", "0", "1", "2", "3"] }),
        SettingId::RawMapMsaa => Some(&Canon { section: "raw_block", key: "map_msaa", tokens: &["", "off", "on"] }),
        SettingId::RawVrsEnabled => Some(&Canon { section: "raw_block", key: "vrs_enabled", tokens: &["", "off", "on"] }),
        SettingId::RawTimecycleQuality => Some(&Canon { section: "raw_block", key: "timecycle_quality", tokens: &["", "low", "medium", "high", "ultra"] }),
        SettingId::RawManualMipBias => Some(&Canon { section: "raw_block", key: "manual_mip_bias", tokens: &["", "-2", "-1", "-0.5", "0", "0.5", "1"] }),
        SettingId::HdrGamutTarget => Some(&HDR_GAMUT_TARGET_CANON),
        SettingId::HdrExposure => Some(&HDR_EXPOSURE_CANON),
        SettingId::HdrHighlights => Some(&HDR_HIGHLIGHTS_CANON),
        SettingId::HdrShadows => Some(&HDR_SHADOWS_CANON),
        SettingId::HdrContrast => Some(&HDR_CONTRAST_CANON),
        SettingId::HdrSaturation => Some(&HDR_SATURATION_CANON),
        SettingId::HdrBlowout => Some(&HDR_BLOWOUT_CANON),
        SettingId::HdrBlackFloor => Some(&HDR_BLACK_FLOOR_CANON),
        SettingId::HdrGradeStrength => Some(&HDR_GRADE_STRENGTH_CANON),
        SettingId::HdrScotopicShift => Some(&HDR_SCOTOPIC_SHIFT_CANON),
        SettingId::HdrLocalExposureShadow => Some(&HDR_LOCAL_EXP_SHADOW_CANON),
        SettingId::HdrLocalExposureHighlight => Some(&HDR_LOCAL_EXP_HIGHLIGHT_CANON),
        SettingId::HdrLocalExposureDetail => Some(&HDR_LOCAL_EXP_DETAIL_CANON),
        SettingId::HdrBloom => Some(&HDR_BLOOM_CANON),
        SettingId::HdrLensFlares => Some(&HDR_LENS_FLARES_CANON),
        SettingId::HdrDynamicGradient => Some(&HDR_DYNAMIC_GRADIENT_CANON),
        SettingId::HdrVignette => Some(&HDR_VIGNETTE_CANON),
        SettingId::MotionBlurScale => Some(&Canon { section: "graphics", key: "motion_blur_scale", tokens: &["0.25", "0.5", "0.75", "1", "1.5", "2"] }),
        SettingId::RrRaw => Some(&Canon { section: "graphics", key: "rr_raw", tokens: &["off", "on"] }),
        SettingId::GraphicsPreset => Some(&Canon { section: "meta", key: "profile", tokens: &["custom", "ps5_pro", "series_x", "series_s", "low_spec_8gb", "high_end_pc", "", "", "", ""] }),
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use larp_settings_core::presets::BUILTIN_PRESETS;
    use larp_settings_core::registry::{Backend, Kind, RAW_BLOCK_REGISTRY, REGISTRY, SearchHit, Surface, SurfaceFilter, Tier, When as Core, search_settings};
    use larp_settings_core::toml::parse_tolerant_bool;

    use crate::host::SAVED_PRESET_SLOTS;
    use crate::settings::{PRESET_CHOICES, Rows, SettingId, Tab, When};

    const NOT_A_ROW_OF_ITS_OWN: [(&str, &str); 0] = [];
    const ROWS_OUTSIDE_LMB_CANON: [SettingId; 8] = [
        SettingId::LookSensitivity,
        SettingId::InvertY,
        SettingId::WheelInvert,
        SettingId::VehicleAutoCenter,
        SettingId::RawTweaks,
        SettingId::RrFireflyClamp,
        SettingId::LocalBubbleScale,
        SettingId::CsmLambda,
    ];

    fn takes(when: Core) -> When {
        match when {
            Core::Live => When::Now,
            Core::FrameReset => When::Reset,
            Core::Restart => When::Start,
        }
    }

    fn row_timing_fits(row: When, key: Core) -> bool {
        row == takes(key) || row == When::Start
    }

    #[test]
    fn a_row_may_wait_for_a_restart_but_never_applies_sooner_than_its_key() {
        for key in [Core::Live, Core::FrameReset, Core::Restart] {
            assert!(row_timing_fits(takes(key), key), "{key:?}");
            assert!(row_timing_fits(When::Start, key), "{key:?}");
        }
        assert!(!row_timing_fits(When::Now, Core::Restart));
        assert!(!row_timing_fits(When::Reset, Core::Restart));
        assert!(!row_timing_fits(When::Now, Core::FrameReset));
    }

    fn rows_for(section: &str, key: &str) -> Vec<SettingId> {
        SettingId::ALL.into_iter().filter(|id| id.canon().is_some_and(|c| c.section == section && c.key == key)).collect()
    }

    #[test]
    fn every_both_setting_has_a_row_with_its_key_choices_default_and_timing() {
        for def in REGISTRY.iter().filter(|def| def.surface == Surface::Both) {
            let rows = rows_for(def.section, def.key);
            if NOT_A_ROW_OF_ITS_OWN.contains(&(def.section, def.key)) {
                assert!(rows.is_empty(), "{}.{}", def.section, def.key);
                continue;
            }
            assert!(!rows.is_empty(), "{}.{} has no F10 row", def.section, def.key);
            for id in rows {
                let canon = id.canon().unwrap();
                let spec = id.spec();
                assert_eq!(canon.tokens.len(), spec.options.len(), "{id:?}");
                for token in canon.tokens {
                    if id == SettingId::GraphicsPreset && token.is_empty() {
                        continue;
                    }
                    assert!(def.accepts(token), "{id:?} writes {token} to {}.{}", def.section, def.key);
                }
                let default = canon.tokens[usize::from(spec.default)];
                assert_eq!(default, def.default, "{id:?} default");
                assert!(row_timing_fits(spec.when, def.when), "{id:?} timing {:?} vs {:?}", spec.when, def.when);
            }
        }
    }

    #[test]
    fn rows_outside_the_shared_registry_use_a_specific_host_route() {
        for id in SettingId::ALL.into_iter().filter(|id| id.listed()) {
            match id.canon() {
                None => assert!(
                    id.game_key().is_some() || ROWS_OUTSIDE_LMB_CANON.contains(&id),
                    "{id:?} has no settings route"
                ),
                Some(c) if c.section == "raw_block" => {}
                Some(c) => assert!(
                    REGISTRY.iter().any(|def| def.surface == Surface::Both && def.section == c.section && def.key == c.key),
                    "{id:?} writes {}.{} which the launcher does not own",
                    c.section,
                    c.key
                ),
            }
        }
        let profile = REGISTRY.iter().find(|def| def.section == "meta" && def.key == "profile").unwrap();
        for preset in BUILTIN_PRESETS.iter() {
            assert!(profile.accepts(&preset.name), "{}", preset.name);
        }
        assert_eq!(SettingId::GraphicsPreset.spec().options, PRESET_CHOICES);
        assert_eq!(PRESET_CHOICES.len(), 1 + BUILTIN_PRESETS.len() + SAVED_PRESET_SLOTS);
        assert_eq!(SettingId::GraphicsPreset.spec().when, When::Start);
        assert_eq!(SettingId::MotionBlur.canon().map(|c| c.key), Some("motion_blur"));
    }

    #[test]
    fn every_launcher_choice_of_a_both_setting_is_reachable_from_its_rows() {
        for def in REGISTRY.iter().filter(|def| def.surface == Surface::Both) {
            let tokens: Vec<&str> = rows_for(def.section, def.key).iter().flat_map(|id| id.canon().unwrap().tokens.iter().copied()).collect();
            if tokens.is_empty() {
                continue;
            }
            let at = format!("{}.{}", def.section, def.key);
            match def.kind {
                Kind::Enum(choices) => {
                    for choice in choices {
                        if def.section == "meta" && def.key == "profile" && matches!(choice.text, "low-end" | "performance" | "restore") {
                            continue;
                        }
                        assert!(tokens.iter().any(|t| t.eq_ignore_ascii_case(choice.text)), "{at} has no row for {}", choice.text);
                    }
                }
                Kind::Bool => {
                    for want in [true, false] {
                        assert!(tokens.iter().any(|t| parse_tolerant_bool(t) == Some(want)), "{at} has no row for {want}");
                    }
                }
                Kind::FloatStep { values } => {
                    for value in values {
                        assert!(tokens.iter().any(|t| t.parse::<f64>().ok() == Some(*value)), "{at} has no row for {value}");
                    }
                }
                Kind::IntRange { .. } | Kind::Text => {}
            }
        }
        for raw in RAW_BLOCK_REGISTRY {
            let shared = REGISTRY.iter().find(|def| matches!(def.backend, Backend::GameBlock { offset, .. } if offset == raw.offset));
            assert!(shared.is_none(), "raw {} shares {:#x} with {:?}", raw.key, raw.offset, shared.map(|def| def.key));
        }
    }

    #[test]
    fn every_raw_block_field_has_one_restart_row_with_game_default_first() {
        let raw_rows = SettingId::ALL.into_iter().filter(|id| id.is_raw()).count();
        assert_eq!(raw_rows, RAW_BLOCK_REGISTRY.len());
        for raw in RAW_BLOCK_REGISTRY {
            let rows = rows_for("raw_block", raw.key);
            assert_eq!(rows.len(), 1, "{}", raw.key);
            let id = rows[0];
            let canon = id.canon().unwrap();
            let spec = id.spec();
            assert_eq!(canon.tokens[0], "", "{id:?}");
            assert!(canon.tokens[1..].iter().eq(raw.choices.iter().map(|c| &c.text)), "{id:?}");
            assert!(canon.tokens[1..].iter().all(|t| raw.accepts(t)), "{id:?}");
            assert_eq!((spec.home, spec.advanced, spec.when, spec.default), (Tab::Experimental, true, When::Start, 0), "{id:?}");
        }
    }

    #[test]
    fn search_finds_standard_experimental_and_raw_entries_as_rows() {
        let hits = search_settings("water", true, SurfaceFilter::F10);
        let tier = |hit: &SearchHit| match hit {
            SearchHit::Setting(def) => def.tier,
            SearchHit::RawBlock(_) => Tier::RawBlock,
        };
        for wanted in [Tier::Standard, Tier::Experimental, Tier::RawBlock] {
            assert!(hits.iter().any(|hit| tier(hit) == wanted), "{wanted:?}");
        }
        let rows = Rows::search("water", true);
        for hit in &hits {
            let (section, key) = match hit {
                SearchHit::Setting(def) => (def.section, def.key),
                SearchHit::RawBlock(raw) => ("raw_block", raw.key),
            };
            if NOT_A_ROW_OF_ITS_OWN.contains(&(section, key)) {
                continue;
            }
            assert!(
                rows.as_slice().iter().any(|id| id.canon().is_some_and(|c| c.section == section && c.key == key)),
                "{section}.{key} is missing from {:?}",
                rows.as_slice()
            );
        }
        let hidden = Rows::search("water", false);
        assert!(!hidden.as_slice().is_empty());
        assert!(!hidden.as_slice().iter().any(|id| id.is_raw()));
    }
}
