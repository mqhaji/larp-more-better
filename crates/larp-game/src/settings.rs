//! The title's graphics settings the layer offers the player (the
//! settings file and the menu over the game, `larp_hle::settings`):
//! where each lies in the title's settings block, its type, the values
//! offered, and when a change reaches the picture.
//!
//! The block (0x6F8 bytes) is the one `frame_settings_mgr_apply` takes
//! and makes current: a profile part at +0x10 and the system part at
//! +0x450, whose graphics part is at +0x460, its advanced graphics part
//! at +0x4E0 and its video part at +0x628. Offsets here are of the
//! block, as read in the title's code.

/// The size of a settings block.
pub const BLOCK_SIZE: usize = 0x6F8;

/// How a field is stored.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Kind {
    /// One byte, 0 or 1.
    Bool,
    U32,
    I32,
    F32,
}

/// What an option sets.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Target {
    /// A field of the title's settings block, at this offset.
    Field { at: usize, kind: Kind },
    /// The render size while an upscaler of ours answers the title's, as
    /// a part of the output size (`apps/larp` `fsr_render_size`).
    UpscalerScale,
    /// Independent render size when DLSS Ray Reconstruction is active (`larp_gpu::dlss::ask_rr_scale`).
    RrScale,
    /// DLSS Ray Reconstruction preset (`larp_gpu::dlss::ask_rr_preset`): auto/D/E/F.
    RrPreset,
    /// The driver's low latency mode (`larp_gpu::reflex`): 0 off, 1 on,
    /// 2 on with boost.
    Reflex,
    /// What answers the title's upscaler (`larp_gpu::dlss`): 0 the
    /// title's own, 1 DLSS, 2 FSR.
    Upscaler,
    /// The upscaled picture's sharpening (`larp_gpu::sharpen`): 0 off
    /// to 1.
    Sharpening,
    HudPlacement,
    HudScale,
    /// The pictures frame generation makes to each of the title's frames
    /// (`larp_gpu::dlssfg`): 0 none, 1 to 5.
    FrameGeneration,
    /// What generates them (`larp_gpu::dlssfg`): 1 DLSS, 2 FSR.
    FrameGenerator,
    /// The levels below the title's choice every streamed texture is asked
    /// for (`larp_gpu::cardmem` `ask_texture_drop`): 0 to 2.
    TextureDetail,
    /// The layer's video memory limit as a share of the card's own memory
    /// (`larp_gpu::cardmem::ask_percent`): 0 off, else 50 to 90.
    VramLimit,
    /// Upscaler mip LOD bias softening in levels (`larp_gpu::sampler::set_upscaler_bias`):
    /// negative = auto by render scale, 0.0..=2.0 = manual offset.
    TextureBias,
    /// Native HDR tone mapping & grading (`larp_gpu::tonemap`, `b13 space50`).
    HdrTonemap { field: u8 },
    /// LARP overlay and performance HUD brightness in nits on HDR outputs (`larp_gpu::hdr::paper_white`).
    HdrOverlayNits,
    /// Opt-in NVAPI CPU-Visible VRAM (CVV) for NVIDIA GPUs with Resizable BAR /
    /// expanded BAR1 (> 256 MiB) when D3D12 `GPU_UPLOAD` is unavailable: 0 off, 1 on.
    NvapiCvv,
    /// The title's first-person view (`larp_hle::firstperson`): 0 off,
    /// 1 on.
    FirstPerson,
    /// Experimental horizontal first-person field of view at 16:9 in whole
    /// degrees, 60 to 120 (`larp_hle::settings::first_person_fov`); `None` leaves the title's own.
    FirstPersonFov,
    /// Display language for the layer's menu, overlay and advisor
    /// (`larp_core::i18n`): index into `LANGUAGE_TAGS`, or `None` for auto.
    Language,
    /// A size, two u32 fields of the title's settings block: the width at
    /// `width_at`, the height at `height_at`. Its choices' values are
    /// [`size`]'s.
    OutputSize { width_at: usize, height_at: usize },
}

impl Target {
    /// The text of what the layer does with one of its own options left
    /// at default; `None` for a field of the title's, whose default is the
    /// title's value.
    pub const fn layer_default(self) -> Option<&'static str> {
        match self {
            Target::Field { .. } | Target::OutputSize { .. } => None,
            Target::Upscaler => Some("DLSS where the card has it, else FSR"),
            Target::UpscalerScale => Some("performance"),
            Target::RrScale => Some("as Upscaler mode"),
            Target::RrPreset => Some("F"),
            Target::Sharpening => Some("off"),
            Target::HudPlacement => Some("centered"),
            Target::HudScale => Some("100%"),
            Target::Reflex => Some("on"),
            Target::FrameGeneration => Some("off"),
            Target::FrameGenerator => Some("DLSS where the card has it, else FSR"),
            Target::TextureDetail => Some("full"),
            Target::VramLimit => Some("off"),
            Target::TextureBias => Some("auto"),
            Target::HdrTonemap { field: 0 } => Some("PhotopicDRT (where HDR is on)"),
            Target::HdrTonemap { field: 1 } => Some("display EDID peak (1000 nits fallback)"),
            Target::HdrTonemap { field: 2 } => Some("203 nits"),
            Target::HdrTonemap { field: 13 } => Some("203 nits"),
            Target::HdrTonemap { field: 14 } => Some("the launcher's screen vignette setting"),
            Target::HdrTonemap { field: 12 } => Some("auto (display EDID)"),
            Target::HdrTonemap { .. } => Some("neutral"),
            Target::HdrOverlayNits => Some("203 nits"),
            Target::NvapiCvv => Some("off"),
            Target::Language => Some("auto"),
            Target::FirstPerson => Some("off"),
            Target::FirstPersonFov => Some("the game's own"),
        }
    }

    /// Whether it sets fields of the title's settings block (else it is one
    /// of the layer's own options).
    pub const fn in_block(self) -> bool {
        match self {
            Target::Field { .. } | Target::OutputSize { .. } => true,
            Target::UpscalerScale
            | Target::RrScale
            | Target::RrPreset
            | Target::Reflex
            | Target::Upscaler
            | Target::Sharpening
            | Target::HudPlacement
            | Target::HudScale
            | Target::FrameGeneration
            | Target::FrameGenerator
            | Target::TextureDetail
            | Target::VramLimit
            | Target::TextureBias
            | Target::HdrTonemap { .. }
            | Target::HdrOverlayNits
            | Target::NvapiCvv
            | Target::FirstPerson
            | Target::FirstPersonFov
            | Target::Language => false,
        }
    }
}

/// A size as one number, a [`Choice`]'s value for [`Target::OutputSize`]:
/// width x 65536 + height. Both sides are below 65536, so the number is
/// below 2^32 and an f64 holds it exactly; [`size_of`] gives the two back.
pub const fn size(width: u32, height: u32) -> f64 {
    (width as u64 * 65536 + height as u64) as f64
}

/// The width and the height of a number made by [`size`].
pub fn size_of(v: f64) -> (u32, u32) {
    let n = v as u64;
    ((n >> 16) as u32, (n & 0xFFFF) as u32)
}

/// When a changed value reaches the game.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum When {
    /// While it runs: the title does not list the field among those
    /// whose change needs a restart (`frame_settings_needs_restart_cmp`),
    /// and the change goes the way the title's own changes go (its
    /// settings manager's set, then its commit at the manager's update).
    Now,
    /// While it runs, by the title's frame reset: the title lists the
    /// field among those whose change it keeps apart
    /// (`frame_settings_needs_restart_cmp`). Its settings manager's set
    /// puts such a change into its restart-pending block and asks for a
    /// frame reset; at the next frame boundary the render thread commits
    /// the block, gives the alias pool back, runs the 48 callbacks that
    /// make the targets, pools and passes again from the current
    /// settings, and builds the pool anew (the frame reset).
    /// The change goes to the same set as one that takes
    /// effect at once.
    Reset,
    /// At the next start, for the reason given: the field's only reader
    /// runs once.
    Start(&'static str),
}

/// The page of the menu and the section of the file.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Page {
    /// Fields whose effect was read in the title's code, and the layer's
    /// own option.
    Picture,
    /// Fields the title reads whose effect on this host is not known.
    Untested,
}

/// One value offered: its text in the file and the menu, and the number
/// stored (as the field's kind; for one of the layer's own options, as its
/// [`Target`] says).
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Choice {
    pub text: &'static str,
    pub value: f64,
}

/// One option of the file and the menu.
#[derive(Debug, Clone, Copy)]
pub struct Setting {
    /// The file's key (ours, not the title's).
    pub key: &'static str,
    pub page: Page,
    pub label: &'static str,
    /// What it does, in one line.
    pub about: &'static str,
    pub target: Target,
    pub choices: &'static [Choice],
    pub when: When,
    /// An environment variable that sets the same thing and wins over
    /// the file.
    pub env: Option<&'static str>,
}

impl Setting {
    /// Effective timing for a specific choice text (e.g. `frame_generator = skodar|xess` requires a restart).
    pub fn when_for_choice(&self, choice_text: &str) -> When {
        if self.target == Target::FrameGenerator && choice_text.eq_ignore_ascii_case("skodar") {
            When::Start("Skodar hooks Streamline before the host device is made")
        } else if self.target == Target::FrameGenerator && choice_text.eq_ignore_ascii_case("xess") {
            When::Start("XeSS frame generation owns the swap chain from startup")
        } else {
            self.when
        }
    }
}

const fn c(text: &'static str, value: f64) -> Choice {
    Choice { text, value }
}

const SWITCH: &[Choice] = &[c("off", 0.0), c("on", 1.0)];
const PEAK_NITS_MIN: usize = 48;
const PEAK_NITS_MAX: usize = 10_000;
const PEAK_NITS_COUNT: usize = PEAK_NITS_MAX - PEAK_NITS_MIN + 1;
const PEAK_NITS_DATA: ([u8; PEAK_NITS_COUNT * 5], [(usize, usize); PEAK_NITS_COUNT]) = {
    let mut bytes = [0u8; PEAK_NITS_COUNT * 5];
    let mut spans = [(0usize, 0usize); PEAK_NITS_COUNT];
    let mut pos = 0usize;
    let mut i = 0usize;
    while i < PEAK_NITS_COUNT {
        let mut n = PEAK_NITS_MIN + i;
        let mut digits = [0u8; 5];
        let mut len = 0usize;
        while n > 0 {
            digits[len] = b'0' + (n % 10) as u8;
            n /= 10;
            len += 1;
        }
        let start = pos;
        let mut d = len;
        while d > 0 {
            d -= 1;
            bytes[pos] = digits[d];
            pos += 1;
        }
        spans[i] = (start, len);
        i += 1;
    }
    (bytes, spans)
};
const PEAK_NITS_ARRAY: [Choice; PEAK_NITS_COUNT] = {
    let mut out = [c("", 0.0); PEAK_NITS_COUNT];
    let mut i = 0usize;
    while i < PEAK_NITS_COUNT {
        let (start, len) = PEAK_NITS_DATA.1[i];
        let slice = PEAK_NITS_DATA.0.split_at(start).1.split_at(len).0;
        let Ok(text) = core::str::from_utf8(slice) else {
            panic!("invalid ASCII digit")
        };
        out[i] = c(text, (PEAK_NITS_MIN + i) as f64);
        i += 1;
    }
    out
};
/// 48..=10000 nits in 1-nit steps.
const PEAK_NITS: &[Choice] = &PEAK_NITS_ARRAY;
/// 48..=500 nits in 1-nit steps (shared by diffuse white and UI brightness, default 203).
const NITS_48_TO_500: &[Choice] = &[c("48", 48.0), c("49", 49.0), c("50", 50.0), c("51", 51.0), c("52", 52.0), c("53", 53.0), c("54", 54.0), c("55", 55.0), c("56", 56.0), c("57", 57.0), c("58", 58.0), c("59", 59.0), c("60", 60.0), c("61", 61.0), c("62", 62.0), c("63", 63.0), c("64", 64.0), c("65", 65.0), c("66", 66.0), c("67", 67.0), c("68", 68.0), c("69", 69.0), c("70", 70.0), c("71", 71.0), c("72", 72.0), c("73", 73.0), c("74", 74.0), c("75", 75.0), c("76", 76.0), c("77", 77.0), c("78", 78.0), c("79", 79.0), c("80", 80.0), c("81", 81.0), c("82", 82.0), c("83", 83.0), c("84", 84.0), c("85", 85.0), c("86", 86.0), c("87", 87.0), c("88", 88.0), c("89", 89.0), c("90", 90.0), c("91", 91.0), c("92", 92.0), c("93", 93.0), c("94", 94.0), c("95", 95.0), c("96", 96.0), c("97", 97.0), c("98", 98.0), c("99", 99.0), c("100", 100.0), c("101", 101.0), c("102", 102.0), c("103", 103.0), c("104", 104.0), c("105", 105.0), c("106", 106.0), c("107", 107.0), c("108", 108.0), c("109", 109.0), c("110", 110.0), c("111", 111.0), c("112", 112.0), c("113", 113.0), c("114", 114.0), c("115", 115.0), c("116", 116.0), c("117", 117.0), c("118", 118.0), c("119", 119.0), c("120", 120.0), c("121", 121.0), c("122", 122.0), c("123", 123.0), c("124", 124.0), c("125", 125.0), c("126", 126.0), c("127", 127.0), c("128", 128.0), c("129", 129.0), c("130", 130.0), c("131", 131.0), c("132", 132.0), c("133", 133.0), c("134", 134.0), c("135", 135.0), c("136", 136.0), c("137", 137.0), c("138", 138.0), c("139", 139.0), c("140", 140.0), c("141", 141.0), c("142", 142.0), c("143", 143.0), c("144", 144.0), c("145", 145.0), c("146", 146.0), c("147", 147.0), c("148", 148.0), c("149", 149.0), c("150", 150.0), c("151", 151.0), c("152", 152.0), c("153", 153.0), c("154", 154.0), c("155", 155.0), c("156", 156.0), c("157", 157.0), c("158", 158.0), c("159", 159.0), c("160", 160.0), c("161", 161.0), c("162", 162.0), c("163", 163.0), c("164", 164.0), c("165", 165.0), c("166", 166.0), c("167", 167.0), c("168", 168.0), c("169", 169.0), c("170", 170.0), c("171", 171.0), c("172", 172.0), c("173", 173.0), c("174", 174.0), c("175", 175.0), c("176", 176.0), c("177", 177.0), c("178", 178.0), c("179", 179.0), c("180", 180.0), c("181", 181.0), c("182", 182.0), c("183", 183.0), c("184", 184.0), c("185", 185.0), c("186", 186.0), c("187", 187.0), c("188", 188.0), c("189", 189.0), c("190", 190.0), c("191", 191.0), c("192", 192.0), c("193", 193.0), c("194", 194.0), c("195", 195.0), c("196", 196.0), c("197", 197.0), c("198", 198.0), c("199", 199.0), c("200", 200.0), c("201", 201.0), c("202", 202.0), c("203", 203.0), c("204", 204.0), c("205", 205.0), c("206", 206.0), c("207", 207.0), c("208", 208.0), c("209", 209.0), c("210", 210.0), c("211", 211.0), c("212", 212.0), c("213", 213.0), c("214", 214.0), c("215", 215.0), c("216", 216.0), c("217", 217.0), c("218", 218.0), c("219", 219.0), c("220", 220.0), c("221", 221.0), c("222", 222.0), c("223", 223.0), c("224", 224.0), c("225", 225.0), c("226", 226.0), c("227", 227.0), c("228", 228.0), c("229", 229.0), c("230", 230.0), c("231", 231.0), c("232", 232.0), c("233", 233.0), c("234", 234.0), c("235", 235.0), c("236", 236.0), c("237", 237.0), c("238", 238.0), c("239", 239.0), c("240", 240.0), c("241", 241.0), c("242", 242.0), c("243", 243.0), c("244", 244.0), c("245", 245.0), c("246", 246.0), c("247", 247.0), c("248", 248.0), c("249", 249.0), c("250", 250.0), c("251", 251.0), c("252", 252.0), c("253", 253.0), c("254", 254.0), c("255", 255.0), c("256", 256.0), c("257", 257.0), c("258", 258.0), c("259", 259.0), c("260", 260.0), c("261", 261.0), c("262", 262.0), c("263", 263.0), c("264", 264.0), c("265", 265.0), c("266", 266.0), c("267", 267.0), c("268", 268.0), c("269", 269.0), c("270", 270.0), c("271", 271.0), c("272", 272.0), c("273", 273.0), c("274", 274.0), c("275", 275.0), c("276", 276.0), c("277", 277.0), c("278", 278.0), c("279", 279.0), c("280", 280.0), c("281", 281.0), c("282", 282.0), c("283", 283.0), c("284", 284.0), c("285", 285.0), c("286", 286.0), c("287", 287.0), c("288", 288.0), c("289", 289.0), c("290", 290.0), c("291", 291.0), c("292", 292.0), c("293", 293.0), c("294", 294.0), c("295", 295.0), c("296", 296.0), c("297", 297.0), c("298", 298.0), c("299", 299.0), c("300", 300.0), c("301", 301.0), c("302", 302.0), c("303", 303.0), c("304", 304.0), c("305", 305.0), c("306", 306.0), c("307", 307.0), c("308", 308.0), c("309", 309.0), c("310", 310.0), c("311", 311.0), c("312", 312.0), c("313", 313.0), c("314", 314.0), c("315", 315.0), c("316", 316.0), c("317", 317.0), c("318", 318.0), c("319", 319.0), c("320", 320.0), c("321", 321.0), c("322", 322.0), c("323", 323.0), c("324", 324.0), c("325", 325.0), c("326", 326.0), c("327", 327.0), c("328", 328.0), c("329", 329.0), c("330", 330.0), c("331", 331.0), c("332", 332.0), c("333", 333.0), c("334", 334.0), c("335", 335.0), c("336", 336.0), c("337", 337.0), c("338", 338.0), c("339", 339.0), c("340", 340.0), c("341", 341.0), c("342", 342.0), c("343", 343.0), c("344", 344.0), c("345", 345.0), c("346", 346.0), c("347", 347.0), c("348", 348.0), c("349", 349.0), c("350", 350.0), c("351", 351.0), c("352", 352.0), c("353", 353.0), c("354", 354.0), c("355", 355.0), c("356", 356.0), c("357", 357.0), c("358", 358.0), c("359", 359.0), c("360", 360.0), c("361", 361.0), c("362", 362.0), c("363", 363.0), c("364", 364.0), c("365", 365.0), c("366", 366.0), c("367", 367.0), c("368", 368.0), c("369", 369.0), c("370", 370.0), c("371", 371.0), c("372", 372.0), c("373", 373.0), c("374", 374.0), c("375", 375.0), c("376", 376.0), c("377", 377.0), c("378", 378.0), c("379", 379.0), c("380", 380.0), c("381", 381.0), c("382", 382.0), c("383", 383.0), c("384", 384.0), c("385", 385.0), c("386", 386.0), c("387", 387.0), c("388", 388.0), c("389", 389.0), c("390", 390.0), c("391", 391.0), c("392", 392.0), c("393", 393.0), c("394", 394.0), c("395", 395.0), c("396", 396.0), c("397", 397.0), c("398", 398.0), c("399", 399.0), c("400", 400.0), c("401", 401.0), c("402", 402.0), c("403", 403.0), c("404", 404.0), c("405", 405.0), c("406", 406.0), c("407", 407.0), c("408", 408.0), c("409", 409.0), c("410", 410.0), c("411", 411.0), c("412", 412.0), c("413", 413.0), c("414", 414.0), c("415", 415.0), c("416", 416.0), c("417", 417.0), c("418", 418.0), c("419", 419.0), c("420", 420.0), c("421", 421.0), c("422", 422.0), c("423", 423.0), c("424", 424.0), c("425", 425.0), c("426", 426.0), c("427", 427.0), c("428", 428.0), c("429", 429.0), c("430", 430.0), c("431", 431.0), c("432", 432.0), c("433", 433.0), c("434", 434.0), c("435", 435.0), c("436", 436.0), c("437", 437.0), c("438", 438.0), c("439", 439.0), c("440", 440.0), c("441", 441.0), c("442", 442.0), c("443", 443.0), c("444", 444.0), c("445", 445.0), c("446", 446.0), c("447", 447.0), c("448", 448.0), c("449", 449.0), c("450", 450.0), c("451", 451.0), c("452", 452.0), c("453", 453.0), c("454", 454.0), c("455", 455.0), c("456", 456.0), c("457", 457.0), c("458", 458.0), c("459", 459.0), c("460", 460.0), c("461", 461.0), c("462", 462.0), c("463", 463.0), c("464", 464.0), c("465", 465.0), c("466", 466.0), c("467", 467.0), c("468", 468.0), c("469", 469.0), c("470", 470.0), c("471", 471.0), c("472", 472.0), c("473", 473.0), c("474", 474.0), c("475", 475.0), c("476", 476.0), c("477", 477.0), c("478", 478.0), c("479", 479.0), c("480", 480.0), c("481", 481.0), c("482", 482.0), c("483", 483.0), c("484", 484.0), c("485", 485.0), c("486", 486.0), c("487", 487.0), c("488", 488.0), c("489", 489.0), c("490", 490.0), c("491", 491.0), c("492", 492.0), c("493", 493.0), c("494", 494.0), c("495", 495.0), c("496", 496.0), c("497", 497.0), c("498", 498.0), c("499", 499.0), c("500", 500.0)];
/// 0.00..=2.00 linear exposure multiplier in 0.01 steps (neutral 1.00).
const EXPOSURE_0_TO_2: &[Choice] = &[c("0.00", 0.00), c("0.01", 0.01), c("0.02", 0.02), c("0.03", 0.03), c("0.04", 0.04), c("0.05", 0.05), c("0.06", 0.06), c("0.07", 0.07), c("0.08", 0.08), c("0.09", 0.09), c("0.10", 0.10), c("0.11", 0.11), c("0.12", 0.12), c("0.13", 0.13), c("0.14", 0.14), c("0.15", 0.15), c("0.16", 0.16), c("0.17", 0.17), c("0.18", 0.18), c("0.19", 0.19), c("0.20", 0.20), c("0.21", 0.21), c("0.22", 0.22), c("0.23", 0.23), c("0.24", 0.24), c("0.25", 0.25), c("0.26", 0.26), c("0.27", 0.27), c("0.28", 0.28), c("0.29", 0.29), c("0.30", 0.30), c("0.31", 0.31), c("0.32", 0.32), c("0.33", 0.33), c("0.34", 0.34), c("0.35", 0.35), c("0.36", 0.36), c("0.37", 0.37), c("0.38", 0.38), c("0.39", 0.39), c("0.40", 0.40), c("0.41", 0.41), c("0.42", 0.42), c("0.43", 0.43), c("0.44", 0.44), c("0.45", 0.45), c("0.46", 0.46), c("0.47", 0.47), c("0.48", 0.48), c("0.49", 0.49), c("0.50", 0.50), c("0.51", 0.51), c("0.52", 0.52), c("0.53", 0.53), c("0.54", 0.54), c("0.55", 0.55), c("0.56", 0.56), c("0.57", 0.57), c("0.58", 0.58), c("0.59", 0.59), c("0.60", 0.60), c("0.61", 0.61), c("0.62", 0.62), c("0.63", 0.63), c("0.64", 0.64), c("0.65", 0.65), c("0.66", 0.66), c("0.67", 0.67), c("0.68", 0.68), c("0.69", 0.69), c("0.70", 0.70), c("0.71", 0.71), c("0.72", 0.72), c("0.73", 0.73), c("0.74", 0.74), c("0.75", 0.75), c("0.76", 0.76), c("0.77", 0.77), c("0.78", 0.78), c("0.79", 0.79), c("0.80", 0.80), c("0.81", 0.81), c("0.82", 0.82), c("0.83", 0.83), c("0.84", 0.84), c("0.85", 0.85), c("0.86", 0.86), c("0.87", 0.87), c("0.88", 0.88), c("0.89", 0.89), c("0.90", 0.90), c("0.91", 0.91), c("0.92", 0.92), c("0.93", 0.93), c("0.94", 0.94), c("0.95", 0.95), c("0.96", 0.96), c("0.97", 0.97), c("0.98", 0.98), c("0.99", 0.99), c("1.00", 1.00), c("1.01", 1.01), c("1.02", 1.02), c("1.03", 1.03), c("1.04", 1.04), c("1.05", 1.05), c("1.06", 1.06), c("1.07", 1.07), c("1.08", 1.08), c("1.09", 1.09), c("1.10", 1.10), c("1.11", 1.11), c("1.12", 1.12), c("1.13", 1.13), c("1.14", 1.14), c("1.15", 1.15), c("1.16", 1.16), c("1.17", 1.17), c("1.18", 1.18), c("1.19", 1.19), c("1.20", 1.20), c("1.21", 1.21), c("1.22", 1.22), c("1.23", 1.23), c("1.24", 1.24), c("1.25", 1.25), c("1.26", 1.26), c("1.27", 1.27), c("1.28", 1.28), c("1.29", 1.29), c("1.30", 1.30), c("1.31", 1.31), c("1.32", 1.32), c("1.33", 1.33), c("1.34", 1.34), c("1.35", 1.35), c("1.36", 1.36), c("1.37", 1.37), c("1.38", 1.38), c("1.39", 1.39), c("1.40", 1.40), c("1.41", 1.41), c("1.42", 1.42), c("1.43", 1.43), c("1.44", 1.44), c("1.45", 1.45), c("1.46", 1.46), c("1.47", 1.47), c("1.48", 1.48), c("1.49", 1.49), c("1.50", 1.50), c("1.51", 1.51), c("1.52", 1.52), c("1.53", 1.53), c("1.54", 1.54), c("1.55", 1.55), c("1.56", 1.56), c("1.57", 1.57), c("1.58", 1.58), c("1.59", 1.59), c("1.60", 1.60), c("1.61", 1.61), c("1.62", 1.62), c("1.63", 1.63), c("1.64", 1.64), c("1.65", 1.65), c("1.66", 1.66), c("1.67", 1.67), c("1.68", 1.68), c("1.69", 1.69), c("1.70", 1.70), c("1.71", 1.71), c("1.72", 1.72), c("1.73", 1.73), c("1.74", 1.74), c("1.75", 1.75), c("1.76", 1.76), c("1.77", 1.77), c("1.78", 1.78), c("1.79", 1.79), c("1.80", 1.80), c("1.81", 1.81), c("1.82", 1.82), c("1.83", 1.83), c("1.84", 1.84), c("1.85", 1.85), c("1.86", 1.86), c("1.87", 1.87), c("1.88", 1.88), c("1.89", 1.89), c("1.90", 1.90), c("1.91", 1.91), c("1.92", 1.92), c("1.93", 1.93), c("1.94", 1.94), c("1.95", 1.95), c("1.96", 1.96), c("1.97", 1.97), c("1.98", 1.98), c("1.99", 1.99), c("2.00", 2.00)];
/// 0..=100 slider mapped to 0.00..=2.00 shader multiplier (neutral 50 -> 1.00).
const PERCENT_2X: &[Choice] = &[c("0", 0.00), c("1", 0.02), c("2", 0.04), c("3", 0.06), c("4", 0.08), c("5", 0.10), c("6", 0.12), c("7", 0.14), c("8", 0.16), c("9", 0.18), c("10", 0.20), c("11", 0.22), c("12", 0.24), c("13", 0.26), c("14", 0.28), c("15", 0.30), c("16", 0.32), c("17", 0.34), c("18", 0.36), c("19", 0.38), c("20", 0.40), c("21", 0.42), c("22", 0.44), c("23", 0.46), c("24", 0.48), c("25", 0.50), c("26", 0.52), c("27", 0.54), c("28", 0.56), c("29", 0.58), c("30", 0.60), c("31", 0.62), c("32", 0.64), c("33", 0.66), c("34", 0.68), c("35", 0.70), c("36", 0.72), c("37", 0.74), c("38", 0.76), c("39", 0.78), c("40", 0.80), c("41", 0.82), c("42", 0.84), c("43", 0.86), c("44", 0.88), c("45", 0.90), c("46", 0.92), c("47", 0.94), c("48", 0.96), c("49", 0.98), c("50", 1.00), c("51", 1.02), c("52", 1.04), c("53", 1.06), c("54", 1.08), c("55", 1.10), c("56", 1.12), c("57", 1.14), c("58", 1.16), c("59", 1.18), c("60", 1.20), c("61", 1.22), c("62", 1.24), c("63", 1.26), c("64", 1.28), c("65", 1.30), c("66", 1.32), c("67", 1.34), c("68", 1.36), c("69", 1.38), c("70", 1.40), c("71", 1.42), c("72", 1.44), c("73", 1.46), c("74", 1.48), c("75", 1.50), c("76", 1.52), c("77", 1.54), c("78", 1.56), c("79", 1.58), c("80", 1.60), c("81", 1.62), c("82", 1.64), c("83", 1.66), c("84", 1.68), c("85", 1.70), c("86", 1.72), c("87", 1.74), c("88", 1.76), c("89", 1.78), c("90", 1.80), c("91", 1.82), c("92", 1.84), c("93", 1.86), c("94", 1.88), c("95", 1.90), c("96", 1.92), c("97", 1.94), c("98", 1.96), c("99", 1.98), c("100", 2.00)];
/// 0..=100 slider mapped to 0.00..=1.00 shader strength.
const PERCENT_1X: &[Choice] = &[c("0", 0.00), c("1", 0.01), c("2", 0.02), c("3", 0.03), c("4", 0.04), c("5", 0.05), c("6", 0.06), c("7", 0.07), c("8", 0.08), c("9", 0.09), c("10", 0.10), c("11", 0.11), c("12", 0.12), c("13", 0.13), c("14", 0.14), c("15", 0.15), c("16", 0.16), c("17", 0.17), c("18", 0.18), c("19", 0.19), c("20", 0.20), c("21", 0.21), c("22", 0.22), c("23", 0.23), c("24", 0.24), c("25", 0.25), c("26", 0.26), c("27", 0.27), c("28", 0.28), c("29", 0.29), c("30", 0.30), c("31", 0.31), c("32", 0.32), c("33", 0.33), c("34", 0.34), c("35", 0.35), c("36", 0.36), c("37", 0.37), c("38", 0.38), c("39", 0.39), c("40", 0.40), c("41", 0.41), c("42", 0.42), c("43", 0.43), c("44", 0.44), c("45", 0.45), c("46", 0.46), c("47", 0.47), c("48", 0.48), c("49", 0.49), c("50", 0.50), c("51", 0.51), c("52", 0.52), c("53", 0.53), c("54", 0.54), c("55", 0.55), c("56", 0.56), c("57", 0.57), c("58", 0.58), c("59", 0.59), c("60", 0.60), c("61", 0.61), c("62", 0.62), c("63", 0.63), c("64", 0.64), c("65", 0.65), c("66", 0.66), c("67", 0.67), c("68", 0.68), c("69", 0.69), c("70", 0.70), c("71", 0.71), c("72", 0.72), c("73", 0.73), c("74", 0.74), c("75", 0.75), c("76", 0.76), c("77", 0.77), c("78", 0.78), c("79", 0.79), c("80", 0.80), c("81", 0.81), c("82", 0.82), c("83", 0.83), c("84", 0.84), c("85", 0.85), c("86", 0.86), c("87", 0.87), c("88", 0.88), c("89", 0.89), c("90", 0.90), c("91", 0.91), c("92", 0.92), c("93", 0.93), c("94", 0.94), c("95", 0.95), c("96", 0.96), c("97", 0.97), c("98", 0.98), c("99", 0.99), c("100", 1.00)];
/// The title's quality levels (its enum table 0x146D70D18 also has
/// Custom 4 and Special 5, which are not offered).
const QUALITY: &[Choice] = &[c("low", 0.0), c("medium", 1.0), c("high", 2.0), c("ultra", 3.0)];
/// Ray-tracing BVH structure levels including the hidden PC fifth tier (`ultra+` = 4, full-detail meshes).
const QUALITY_BVH: &[Choice] = &[c("low", 0.0), c("medium", 1.0), c("high", 2.0), c("ultra", 3.0), c("ultra+", 4.0)];

const fn field(at: usize, kind: Kind) -> Target {
    Target::Field { at, kind }
}

const fn untested(
    key: &'static str,
    label: &'static str,
    about: &'static str,
    at: usize,
    kind: Kind,
    choices: &'static [Choice],
    when: When,
) -> Setting {
    Setting { key, page: Page::Untested, label, about, target: field(at, kind), choices, when, env: None }
}

/// Every option, in the order of the file and the menu. Left out of the
/// title's graphics, advanced graphics and video parts: what the layer's
/// presentation decides on this host (adapter and output, the other
/// resolutions, refresh rate, the window, triple buffering) and the HDR
/// fields (the layer's swap chain is not an HDR one).
pub const SETTINGS: &[Setting] = &[
    Setting {
        key: "language",
        page: Page::Picture,
        label: "Language",
        about: "Display language for the menu, performance overlay and advisor. Takes effect immediately.",
        target: Target::Language,
        choices: &[
            c("en", 0.0),
            c("de", 1.0),
            c("fr", 2.0),
            c("pl", 3.0),
            c("tr", 4.0),
            c("zh-CN", 5.0),
            c("zh-TW", 6.0),
            c("es", 7.0),
            c("pt-BR", 8.0),
            c("ru", 9.0),
        ],
        when: When::Now,
        env: Some("LARP_LANGUAGE"),
    },
    Setting {
        key: "resolution",
        page: Page::Picture,
        label: "Resolution",
        about: "Output size the title renders at: its window, its back buffers and the targets sized from the output (the render size is a part of it).",
        // video.resolutionFullscreen: frame_settings_fill_device_cfg copies
        // it into the device config and takes the mode of that size from
        // the title's own fixed list (these five sizes; one not in it
        // becomes a listed one there, while the frame resets take the
        // setting as it is). rdev_init makes the window and the back
        // buffers at the config's size, once; nothing makes the back
        // buffers again for a changed size.
        target: Target::OutputSize { width_at: 0x654, height_at: 0x658 },
        choices: &[
            c("5120x2160", size(5120, 2160)),
            c("3840x2160", size(3840, 2160)),
            c("5120x1440", size(5120, 1440)),
            c("3840x1600", size(3840, 1600)),
            c("3440x1440", size(3440, 1440)),
            c("2560x1600", size(2560, 1600)),
            c("2560x1440", size(2560, 1440)),
            c("2560x1080", size(2560, 1080)),
            c("1920x1200", size(1920, 1200)),
            c("1920x1080", size(1920, 1080)),
            c("1664x936", size(1664, 936)),
            c("1280x720", size(1280, 720)),
        ],
        when: When::Start("the title makes its window and back buffers at this size once, at start"),
        env: Some("LARP_RESOLUTION"),
    },
    Setting {
        key: "frame_rate",
        page: Page::Picture,
        label: "Frame-rate cap",
        about: "Frames a second the title aims for: the frame interval it asks for and the least step of its game clock.",
        // video.frameRateLimit: frame_settings_apply_display_q makes the
        // target interval and the game timer's least step from it at
        // every apply.
        target: field(0x660, Kind::U32),
        choices: &[
            c("30", 30.0),
            c("40", 40.0),
            c("60", 60.0),
            c("120", 120.0),
            c("240", 240.0),
            c("unlimited", 1000.0),
        ],
        when: When::Now,
        env: Some("LARP_FRAME_RATE"),
    },
    Setting {
        key: "upscaler",
        page: Page::Picture,
        label: "Upscaler",
        about: "What upscales the picture: NVIDIA DLSS, AMD FSR (FSR 4 on the AMD cards that have it, else FSR 3.1), DittoSR (its folder dittosr beside larp.exe, or LARP_DITTOSR_PATH), or Intel XeSS (xess\\libxess.dll beside larp.exe, or LARP_XESS_PATH), in place of the title's own, which renders at two thirds of the output size (off).",
        target: Target::Upscaler,
        choices: &[c("off", 0.0), c("dlss", 1.0), c("fsr", 2.0), c("dittosr", 3.0), c("xess", 4.0), c("dlss-rr", 5.0)],
        when: When::Reset,
        env: Some("LARP_UPSCALER"),
    },
    Setting {
        key: "upscaler_mode",
        page: Page::Picture,
        label: "Upscaler mode",
        about: "Render size while DLSS, FSR or DittoSR upscales, each side as a part of the output's: native 1 (anti-aliasing alone), ultra quality 0.77, quality 0.667, balanced 0.58, performance 0.5, ultra performance 0.333, to the nearest multiple of 16 pixels.",
        target: Target::UpscalerScale,
        choices: &[
            c("native", 1.0),
            c("ultra quality", 0.77),
            c("quality", 2.0 / 3.0),
            c("balanced", 0.58),
            c("performance", 0.5),
            c("ultra performance", 1.0 / 3.0),
        ],
        when: When::Reset,
        env: Some("LARP_UPSCALER_SCALE"),
    },
    Setting {
        key: "rr_mode",
        page: Page::Picture,
        label: "Ray Reconstruction mode",
        about: "Render scale used when DLSS Ray Reconstruction is active (default follows upscaler_mode).",
        target: Target::RrScale,
        choices: &[
            c("native", 1.0),
            c("quality", 2.0 / 3.0),
            c("balanced", 0.58),
            c("performance", 0.5),
            c("ultra performance", 1.0 / 3.0),
        ],
        when: When::Reset,
        env: Some("LARP_DLSS_RR_SCALE"),
    },
    Setting {
        key: "rr_preset",
        page: Page::Picture,
        label: "Ray Reconstruction preset",
        about: "DLSS Ray Reconstruction transformer model preset (D, E, F or the NVIDIA default).",
        target: Target::RrPreset,
        choices: &[c("auto", 0.0), c("d", 4.0), c("e", 5.0), c("f", 6.0)],
        when: When::Reset,
        env: Some("LARP_DLSS_RR_PRESET"),
    },
    Setting {
        key: "upscaler_sharpening",
        page: Page::Picture,
        label: "Upscaler sharpening",
        about: "Sharpening of the upscaled picture: FSR's own under FSR, NVIDIA Image Scaling's under DLSS, none with the title's own upscaler. DittoSR sharpens by its own dittosr.ini (sharpness). The title's own sharpening never runs with an upscaler.",
        target: Target::Sharpening,
        choices: &[
            c("off", 0.0),
            c("0.1", 0.1),
            c("0.2", 0.2),
            c("0.3", 0.3),
            c("0.4", 0.4),
            c("0.5", 0.5),
            c("0.6", 0.6),
            c("0.7", 0.7),
            c("0.8", 0.8),
            c("0.9", 0.9),
            c("1", 1.0),
        ],
        when: When::Now,
        env: Some("LARP_SHARPENING"),
    },
    Setting {
        key: "hud_placement",
        page: Page::Picture,
        label: "HUD placement",
        about: "Experimental radar placement on native ultrawide output.",
        target: Target::HudPlacement,
        choices: &[c("centered", 0.0), c("screen edges", 1.0)],
        when: When::Now,
        env: Some("LARP_HUD_PLACEMENT"),
    },
    Setting {
        key: "hud_scale",
        page: Page::Picture,
        label: "HUD scale",
        about: "Experimental radar size, anchored at the bottom left.",
        target: Target::HudScale,
        choices: &[c("50%", 0.5), c("75%", 0.75), c("100%", 1.0), c("125%", 1.25), c("150%", 1.5)],
        when: When::Now,
        env: Some("LARP_HUD_SCALE"),
    },
    Setting {
        key: "frame_generation",
        page: Page::Picture,
        label: "Frame generation",
        about: "Pictures generated between the title's frames: one to five to each (2x to 6x; FSR and DittoSR make one). Needs DLSS, FSR or DittoSR upscaling.",
        target: Target::FrameGeneration,
        choices: &[c("off", 0.0), c("2x", 1.0), c("3x", 2.0), c("4x", 3.0), c("5x", 4.0), c("6x", 5.0)],
        when: When::Now,
        env: Some("LARP_FRAME_GENERATION"),
    },
    Setting {
        key: "frame_generator",
        page: Page::Picture,
        label: "Frame generator",
        about: "What generates the pictures between the title's frames: NVIDIA DLSS frame generation, AMD FSR's, Intel XeSS FG, MVFG, the layer's own (any card, up to 6x), DittoSR's (its ini's frame_gen=1), or Skodar (retired alias for NVIDIA Streamline DLSS-G). Each works with each upscaler.",
        target: Target::FrameGenerator,
        choices: &[c("dlss", 1.0), c("fsr", 2.0), c("mvfg", 3.0), c("ditto", 4.0), c("skodar", 5.0), c("xess", 6.0)],
        when: When::Now,
        env: Some("LARP_FRAME_GENERATOR"),
    },
    Setting {
        key: "reflex",
        page: Page::Picture,
        label: "NVIDIA Reflex",
        about: "The driver starts each frame's game tick as late as the card can take the frame, so what the pad does shows sooner. Boost also holds the card at its highest clock. NVIDIA cards.",
        target: Target::Reflex,
        choices: &[c("off", 0.0), c("on", 1.0), c("boost", 2.0)],
        when: When::Now,
        env: Some("LARP_REFLEX"),
    },
    Setting {
        key: "texture_detail",
        page: Page::Picture,
        label: "Texture detail",
        about: "Streamed textures one or two levels coarser than the title asks for, at every distance: each level down takes about three quarters off the nearest textures' memory on the card. For a card whose memory fills (the VRAM row of the panel, F9).",
        target: Target::TextureDetail,
        choices: &[c("full", 0.0), c("1 level down", 1.0), c("2 levels down", 2.0)],
        when: When::Now,
        env: Some("LARP_TEXTURE_DETAIL"),
    },
    Setting {
        key: "vram_limit",
        page: Page::Picture,
        label: "Video memory limit",
        about: "Holds the layer to a share of the card's own memory (50% to 95%): kept textures and pools stay under it.",
        target: Target::VramLimit,
        choices: &[
            c("off", 0.0),
            c("95%", 95.0),
            c("90%", 90.0),
            c("85%", 85.0),
            c("80%", 80.0),
            c("75%", 75.0),
            c("70%", 70.0),
            c("65%", 65.0),
            c("60%", 60.0),
            c("55%", 55.0),
            c("50%", 50.0),
        ],
        when: When::Now,
        env: Some("LARP_CARD_BUDGET_PERCENT"),
    },
    Setting {
        key: "texture_bias",
        page: Page::Picture,
        label: "Texture sharpness bias",
        about: "Upscaler mip LOD bias offset (auto adjusts by render scale to keep textures sharp without moire; 0 uses raw title bias).",
        target: Target::TextureBias,
        choices: &[
            c("auto", -1.0),
            c("0", 0.0),
            c("0.25", 0.25),
            c("0.5", 0.5),
            c("0.75", 0.75),
            c("1", 1.0),
            c("1.25", 1.25),
            c("1.5", 1.5),
            c("2", 2.0),
        ],
        when: When::Now,
        env: Some("LARP_TEXTURE_BIAS"),
    },
    Setting {
        key: "nvapi_cvv",
        page: Page::Picture,
        label: "NVAPI CPU-Visible VRAM (CVV)",
        about: "Opt-in NVIDIA NVAPI CPU-visible VRAM for NVIDIA GPUs with Resizable BAR / expanded BAR1 (> 256 MiB) when D3D12 GPU_UPLOAD is unavailable (e.g. Windows 10 or pre-24H2 Windows 11 ReBAR RTX 30/40/50). Off by default; takes effect on next start.",
        target: Target::NvapiCvv,
        choices: &[c("off", 0.0), c("on", 1.0)],
        when: When::Start("host GPU upload buffers are chosen once at device startup"),
        env: Some("LARP_CVV"),
    },
    Setting {
        key: "hdr_tonemap",
        page: Page::Picture,
        label: "HDR tone mapper",
        about: "Tone mapping and grading before the HUD in HDR. Vanilla keeps the game's own curve; Vanilla+ extends it for HDR; PhotopicDRT and PsychoV-37 replace it; SDR outputs SDR inside HDR.",
        target: Target::HdrTonemap { field: 0 },
        choices: &[c("vanilla", 0.0), c("vanilla_plus", 1.0), c("photopic_drt", 2.0), c("psychov", 3.0), c("sdr", 4.0)],
        when: When::Now,
        env: Some("LARP_HDR_TONEMAP"),
    },
    Setting {
        key: "hdr_peak_nits",
        page: Page::Picture,
        label: "HDR peak brightness",
        about: "Peak luminance target in nits (48 to 10000) when Auto Peak Brightness is off. Defaults to the display EDID peak.",
        target: Target::HdrTonemap { field: 1 },
        choices: PEAK_NITS,
        when: When::Now,
        env: Some("LARP_HDR_PEAK_NITS"),
    },
    Setting {
        key: "hdr_game_nits",
        page: Page::Picture,
        label: "HDR diffuse white",
        about: "Scene diffuse white brightness in nits (48 to 500, default 203).",
        target: Target::HdrTonemap { field: 2 },
        choices: NITS_48_TO_500,
        when: When::Now,
        env: Some("LARP_HDR_GAME_NITS"),
    },
    Setting {
        key: "hdr_overlay_nits",
        page: Page::Picture,
        label: "HDR overlay brightness",
        about: "LARP overlay and performance HUD brightness in nits on HDR outputs (48 to 500, default 203).",
        target: Target::HdrOverlayNits,
        choices: NITS_48_TO_500,
        when: When::Now,
        env: Some("LARP_HDR_OVERLAY_NITS"),
    },
    Setting {
        key: "hdr_ui_nits",
        page: Page::Picture,
        label: "HDR UI brightness",
        about: "Game UI and HUD diffuse white brightness in nits (48 to 500, default 203).",
        target: Target::HdrTonemap { field: 13 },
        choices: NITS_48_TO_500,
        when: When::Now,
        env: Some("LARP_HDR_UI_NITS"),
    },
    Setting {
        key: "hdr_vignette",
        page: Page::Picture,
        label: "HDR vignette",
        about: "Controls vignette strength (100 keeps the game's strength, 0 removes it).",
        target: Target::HdrTonemap { field: 14 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_VIGNETTE"),
    },
    Setting {
        key: "hdr_black_floor",
        page: Page::Picture,
        label: "HDR flare",
        about: "Shadow toe / flare adjustment (0 neutral, higher deepens near-black shadow falloff).",
        target: Target::HdrTonemap { field: 10 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_FLARE"),
    },
    Setting {
        key: "hdr_exposure",
        page: Page::Picture,
        label: "HDR exposure",
        about: "Linear exposure multiplier before tone mapping (1.00 neutral).",
        target: Target::HdrTonemap { field: 4 },
        choices: EXPOSURE_0_TO_2,
        when: When::Now,
        env: Some("LARP_HDR_EXPOSURE"),
    },
    Setting {
        key: "hdr_highlights",
        page: Page::Picture,
        label: "HDR highlights",
        about: "Highlight adjustment (50 neutral).",
        target: Target::HdrTonemap { field: 5 },
        choices: PERCENT_2X,
        when: When::Now,
        env: Some("LARP_HDR_HIGHLIGHTS"),
    },
    Setting {
        key: "hdr_shadows",
        page: Page::Picture,
        label: "HDR shadows",
        about: "Shadow adjustment (50 neutral).",
        target: Target::HdrTonemap { field: 6 },
        choices: PERCENT_2X,
        when: When::Now,
        env: Some("LARP_HDR_SHADOWS"),
    },
    Setting {
        key: "hdr_contrast",
        page: Page::Picture,
        label: "HDR contrast",
        about: "Contrast around mid gray (50 neutral).",
        target: Target::HdrTonemap { field: 7 },
        choices: PERCENT_2X,
        when: When::Now,
        env: Some("LARP_HDR_CONTRAST"),
    },
    Setting {
        key: "hdr_saturation",
        page: Page::Picture,
        label: "HDR saturation",
        about: "Global saturation (50 neutral).",
        target: Target::HdrTonemap { field: 8 },
        choices: PERCENT_2X,
        when: When::Now,
        env: Some("LARP_HDR_SATURATION"),
    },
    Setting {
        key: "hdr_blowout",
        page: Page::Picture,
        label: "HDR blowout",
        about: "Desaturates the brightest highlights toward white (0 off).",
        target: Target::HdrTonemap { field: 9 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_BLOWOUT"),
    },
    Setting {
        key: "hdr_grade_strength",
        page: Page::Picture,
        label: "HDR scene grading",
        about: "How much of the game's own color grade is kept (100 all).",
        target: Target::HdrTonemap { field: 11 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_GRADE_STRENGTH"),
    },
    Setting {
        key: "hdr_gamut_target",
        page: Page::Picture,
        label: "HDR target gamut",
        about: "Target color gamut for HDR tone mapping (auto uses display EDID primaries clamped to BT.2020; dci_p3 or bt2020 override it).",
        target: Target::HdrTonemap { field: 12 },
        choices: &[c("auto", 0.0), c("dci_p3", 1.0), c("bt2020", 2.0)],
        when: When::Now,
        env: Some("LARP_HDR_GAMUT_TARGET"),
    },
    Setting {
        key: "hdr_scotopic_shift",
        page: Page::Picture,
        label: "HDR scotopic shift",
        about: "Strength of the dark-area blue shift toward rod tint (100 keeps the game's strength, 0 removes it).",
        target: Target::HdrTonemap { field: 27 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_SCOTOPIC_SHIFT"),
    },
    Setting {
        key: "hdr_bloom",
        page: Page::Picture,
        label: "HDR bloom",
        about: "Strength of the game's bloom blend (100 keeps the game's strength, 0 removes it).",
        target: Target::HdrTonemap { field: 28 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_BLOOM"),
    },
    Setting {
        key: "hdr_lens_flares",
        page: Page::Picture,
        label: "HDR lens flares",
        about: "Strength of lens flares and star glare (100 keeps the game's strength, 0 removes it).",
        target: Target::HdrTonemap { field: 29 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_LENS_FLARES"),
    },
    Setting {
        key: "hdr_dynamic_gradient",
        page: Page::Picture,
        label: "HDR dynamic gradient",
        about: "Strength of directional screen tint and graduated darkening (100 keeps the game's strength, 0 removes it).",
        target: Target::HdrTonemap { field: 30 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_DYNAMIC_GRADIENT"),
    },
    Setting {
        key: "hdr_local_exposure_shadow",
        page: Page::Picture,
        label: "HDR shadow contrast",
        about: "Modulates local exposure shadow contrast toward neutral (100 keeps the game's value, 0 disables it).",
        target: Target::HdrTonemap { field: 31 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_LOCAL_EXPOSURE_SHADOW"),
    },
    Setting {
        key: "hdr_local_exposure_highlight",
        page: Page::Picture,
        label: "HDR highlight contrast",
        about: "Modulates local exposure highlight contrast toward neutral (100 keeps the game's value, 0 disables it).",
        target: Target::HdrTonemap { field: 32 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_LOCAL_EXPOSURE_HIGHLIGHT"),
    },
    Setting {
        key: "hdr_local_exposure_detail",
        page: Page::Picture,
        label: "HDR detail contrast",
        about: "Modulates local exposure detail contrast toward neutral (100 keeps the game's value, 0 disables it).",
        target: Target::HdrTonemap { field: 33 },
        choices: PERCENT_1X,
        when: When::Now,
        env: Some("LARP_HDR_LOCAL_EXPOSURE_DETAIL"),
    },
    Setting {
        key: "first_person",
        page: Page::Picture,
        label: "First-person view",
        about: "The view from the character's eyes, on foot and driving (the title has it, no control of its reaches it). F7 switches it too. Game build 1.0.2.1 only.",
        target: Target::FirstPerson,
        choices: SWITCH,
        when: When::Now,
        env: Some("LARP_FIRST_PERSON"),
    },
    Setting {
        key: "first_person_fov",
        page: Page::Picture,
        label: "First-person FOV (Experimental)",
        about: "Experimental. Base horizontal field of view in first person, measured at 16:9; default keeps the game's own. Zoom and aiming keep their ratio. Game build 1.0.2.1 only.",
        target: Target::FirstPersonFov,
        choices: &[c("60", 60.0), c("61", 61.0), c("62", 62.0), c("63", 63.0), c("64", 64.0), c("65", 65.0), c("66", 66.0), c("67", 67.0), c("68", 68.0), c("69", 69.0), c("70", 70.0), c("71", 71.0), c("72", 72.0), c("73", 73.0), c("74", 74.0), c("75", 75.0), c("76", 76.0), c("77", 77.0), c("78", 78.0), c("79", 79.0), c("80", 80.0), c("81", 81.0), c("82", 82.0), c("83", 83.0), c("84", 84.0), c("85", 85.0), c("86", 86.0), c("87", 87.0), c("88", 88.0), c("89", 89.0), c("90", 90.0), c("91", 91.0), c("92", 92.0), c("93", 93.0), c("94", 94.0), c("95", 95.0), c("96", 96.0), c("97", 97.0), c("98", 98.0), c("99", 99.0), c("100", 100.0), c("101", 101.0), c("102", 102.0), c("103", 103.0), c("104", 104.0), c("105", 105.0), c("106", 106.0), c("107", 107.0), c("108", 108.0), c("109", 109.0), c("110", 110.0), c("111", 111.0), c("112", 112.0), c("113", 113.0), c("114", 114.0), c("115", 115.0), c("116", 116.0), c("117", 117.0), c("118", 118.0), c("119", 119.0), c("120", 120.0)],
        when: When::Now,
        env: None,
    },
    Setting {
        key: "scaling_mode",
        page: Page::Picture,
        label: "Render scale (title's)",
        about: "The title's own render size as a part of the output size; while DLSS or FSR upscales its size is used instead.",
        // advancedGraphics.scalingMode: frame_render_ratio_by_mode_q.
        target: field(0x594, Kind::I32),
        choices: &[
            c("1/1", 0.0),
            c("1/2", 1.0),
            c("2/3", 2.0),
            c("3/4", 3.0),
            c("4/5", 4.0),
            c("5/6", 5.0),
            c("7/8", 6.0),
            c("9/10", 7.0),
            c("11/12", 8.0),
            c("14/15", 9.0),
            c("29/30", 10.0),
        ],
        when: When::Reset,
        env: None,
    },
    Setting {
        key: "taa",
        page: Page::Picture,
        label: "Temporal anti-aliasing",
        about: "The title's temporal anti-aliasing: 0 turns it off, above 0 on. Under DLSS, FSR and DittoSR the title already runs its FidelityFX path instead of its own TAA2 pass, so leave it at default (the title's own value).",
        // graphics.taa: frame_settings_apply_sharpen_taa_fsr (> 0, == 1).
        target: field(0x4CC, Kind::I32),
        choices: &[c("0", 0.0), c("1", 1.0), c("2", 2.0)],
        when: When::Reset,
        env: None,
    },
    Setting {
        key: "motion_blur",
        page: Page::Picture,
        label: "Motion blur",
        about: "The title's motion blur.",
        // advancedGraphics.motionBlur: frame_settings_apply_motion_blur.
        target: field(0x56C, Kind::Bool),
        choices: SWITCH,
        when: When::Reset,
        env: None,
    },
    Setting {
        key: "motion_blur_limit",
        page: Page::Picture,
        label: "Motion blur limit",
        about: "Longest blur, the limit of the motion blur's length (the title's default is 16).",
        // advancedGraphics.motionBlurLimit: read every frame by
        // frame_settings_apply_motion_blur.
        target: field(0x570, Kind::F32),
        choices: &[c("4", 4.0), c("8", 8.0), c("12", 12.0), c("16", 16.0), c("24", 24.0), c("32", 32.0)],
        when: When::Now,
        env: None,
    },
    Setting {
        key: "motion_blur_scale",
        page: Page::Picture,
        label: "Motion blur scale",
        about: "Strength of the motion blur, a factor on its length (the title's default is 1).",
        target: field(0x574, Kind::F32),
        choices: &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0)],
        when: When::Now,
        env: None,
    },
    Setting {
        key: "gamma",
        page: Page::Picture,
        label: "Gamma",
        about: "The picture's gamma, 2.4 at the title's default of 15 (gamma x 0.0533 + 1.6).",
        // graphics.gamma: frame_render_settings_init_q at the renderer's
        // start, and frame_settings_listener_gamma_q, a listener of the
        // settings manager's, at every apply that changes it.
        target: field(0x490, Kind::U32),
        choices: &[
            c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0), c("4", 4.0), c("5", 5.0), c("6", 6.0), c("7", 7.0),
            c("8", 8.0), c("9", 9.0), c("10", 10.0), c("11", 11.0), c("12", 12.0), c("13", 13.0), c("14", 14.0),
            c("15", 15.0), c("16", 16.0), c("17", 17.0), c("18", 18.0), c("19", 19.0), c("20", 20.0), c("21", 21.0),
            c("22", 22.0), c("23", 23.0), c("24", 24.0), c("25", 25.0), c("26", 26.0), c("27", 27.0), c("28", 28.0),
            c("29", 29.0), c("30", 30.0),
        ],
        when: When::Now,
        env: None,
    },
    Setting {
        key: "sync_interval",
        page: Page::Picture,
        label: "Sync interval",
        about: "Display refreshes a frame; it sets the frame rate only while the frame-rate cap is 0.",
        // video.vSync: frame_settings_target_fps.
        target: field(0x664, Kind::U32),
        choices: &[c("1", 1.0), c("2", 2.0), c("3", 3.0), c("4", 4.0)],
        when: When::Reset,
        env: None,
    },
    untested("ambient_lighting_quality", "Ambient lighting quality", "Quality of the ambient lighting.", 0x494, Kind::I32, QUALITY, When::Reset),
    untested("desired_fps", "Desired frame rate", "A frame rate the title keeps beside the cap; no reader of it was found.", 0x49c, Kind::U32, &[c("30", 30.0), c("40", 40.0), c("60", 60.0)], When::Now),
    untested("directional_shadow_quality", "Sun shadow quality", "Quality of the sun's shadows.", 0x4a0, Kind::I32, QUALITY, When::Reset),
    untested("global_illumination_quality", "Global illumination quality", "Quality of the global illumination.", 0x4a8, Kind::I32, QUALITY, When::Reset),
    untested("graphics_quality_preset", "Graphics quality preset", "The title's graphics preset number; no reader of it was found.", 0x4ac, Kind::F32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0)], When::Now),
    untested("lighting_quality", "Lighting quality", "Quality of the lighting.", 0x4b4, Kind::I32, QUALITY, When::Now),
    untested("local_shadow_quality", "Local shadow quality", "Quality of the shadows of local lights.", 0x4b8, Kind::I32, QUALITY, When::Reset),
    untested("mirror_quality", "Mirror quality", "Quality of mirror reflections.", 0x4bc, Kind::I32, QUALITY, When::Reset),
    untested("particle_quality", "Particle quality", "Quality of particles.", 0x4c0, Kind::I32, QUALITY, When::Now),
    untested("reflection_quality", "Reflection quality", "Quality of reflections.", 0x4c4, Kind::I32, QUALITY, When::Reset),
    untested("subsurface_scatter_quality", "Subsurface scattering", "Quality of subsurface scattering (skin and the like).", 0x4c8, Kind::I32, QUALITY, When::Reset),
    untested("tessellation", "Tessellation", "Tessellation level.", 0x4d0, Kind::I32, QUALITY, When::Now),
    untested("texture_quality", "Texture quality", "Texture quality; no reader of it was found.", 0x4d4, Kind::I32, QUALITY, When::Now),
    untested("volumetrics_quality", "Volumetrics quality", "Quality of volumetric effects (fog, light shafts).", 0x4d8, Kind::I32, QUALITY, When::Now),
    untested("water_quality", "Water quality", "Quality of water.", 0x4dc, Kind::I32, QUALITY, When::Now),
    untested("async_compute_enabled", "Asynchronous compute", "Lets the title run work on its asynchronous compute queue.", 0x4f0, Kind::Bool, SWITCH, When::Now),
    untested("alpha_transmission", "Light through thin surfaces", "Quality of light through thin surfaces (leaves, cloth).", 0x4f4, Kind::I32, QUALITY, When::Now),
    untested("bvh_quality", "Ray-tracing structure quality", "Quality of the ray-tracing structures (ultra+ uses full-detail BVH geometry).", 0x4f8, Kind::I32, QUALITY_BVH, When::Now),
    untested("damage_models_enabled", "Damage models", "Damage models of vehicles and objects.", 0x4fc, Kind::Bool, SWITCH, When::Now),
    untested("decal_quality", "Decal quality", "Quality of decals.", 0x500, Kind::I32, QUALITY, When::Now),
    untested("decoration_resolution_shift", "Decoration texture shift", "Resolution of decoration textures, as a power-of-two shift down.", 0x504, Kind::I32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0)], When::Reset),
    untested("deepsurface_quality", "Deep surface quality", "Quality of deep surfaces (snow, mud, sand that deforms). The High End PC preset uses High because Ultra can flicker on sand and mud.", 0x508, Kind::I32, QUALITY, When::Reset),
    untested("directional_screen_space_shadow_quality", "Sun screen-space shadows", "Quality of the sun's screen-space shadows.", 0x50c, Kind::F32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0)], When::Now),
    untested("fur_display_quality", "Fur display quality", "Quality of fur.", 0x514, Kind::I32, QUALITY, When::Now),
    untested("grass_lod", "Grass detail distance", "Distance scale of grass detail.", 0x518, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("hair_gpu_memory_budget", "Hair memory budget", "Memory budget of hair on the card.", 0x51c, Kind::I32, QUALITY, When::Now),
    untested("hair_simulation_quality", "Hair simulation quality", "Quality of the hair simulation.", 0x520, Kind::I32, QUALITY, When::Now),
    untested("lod_scale", "Object detail distance", "Distance scale of object detail.", 0x524, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_global", "Texture distance, all", "Texture detail distance scale, all textures.", 0x528, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_mat_high", "Texture distance, high mat.", "Texture detail distance scale, high-detail materials.", 0x52c, Kind::F32, &[c("0.0625", 0.0625), c("0.125", 0.125), c("0.1875", 0.1875), c("0.25", 0.25), c("0.375", 0.375), c("0.5", 0.5), c("1", 1.0)], When::Now),
    untested("tex_lod_scale_mat_med", "Texture distance, medium mat.", "Texture detail distance scale, medium-detail materials.", 0x530, Kind::F32, &[c("0.125", 0.125), c("0.25", 0.25), c("0.375", 0.375), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("2", 2.0)], When::Now),
    untested("tex_lod_scale_mat_low", "Texture distance, low mat.", "Texture detail distance scale, low-detail materials.", 0x534, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_buildings", "Texture distance, buildings", "Texture detail distance scale, buildings.", 0x538, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_objects", "Texture distance, objects", "Texture detail distance scale, objects.", 0x53c, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_hd", "Texture distance, HD models", "Texture detail distance scale, high-detail models.", 0x540, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_orphan_hd", "Texture distance, lone HD", "Texture detail distance scale, high-detail models without a parent.", 0x544, Kind::F32, &[c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("tex_lod_scale_lod", "Texture distance, distant", "Texture detail distance scale, distant models.", 0x548, Kind::F32, &[c("0.5", 0.5), c("1", 1.0), c("1.5", 1.5), c("2", 2.0), c("3", 3.0), c("4", 4.0), c("8", 8.0)], When::Now),
    untested("tex_lod_scale_slod1", "Texture distance, far 1", "Texture detail distance scale, far models, level 1.", 0x54c, Kind::F32, &[c("1", 1.0), c("2", 2.0), c("3", 3.0), c("4", 4.0), c("6", 6.0), c("8", 8.0), c("16", 16.0)], When::Now),
    untested("tex_lod_scale_slod2", "Texture distance, far 2", "Texture detail distance scale, far models, level 2.", 0x550, Kind::F32, &[c("2", 2.0), c("4", 4.0), c("6", 6.0), c("8", 8.0), c("12", 12.0), c("16", 16.0), c("32", 32.0)], When::Now),
    untested("tex_lod_scale_slod3", "Texture distance, far 3", "Texture detail distance scale, far models, level 3.", 0x554, Kind::F32, &[c("4", 4.0), c("8", 8.0), c("12", 12.0), c("16", 16.0), c("24", 24.0), c("32", 32.0), c("64", 64.0)], When::Now),
    untested("tex_lod_scale_slod4", "Texture distance, far 4", "Texture detail distance scale, far models, level 4.", 0x558, Kind::F32, &[c("8", 8.0), c("16", 16.0), c("24", 24.0), c("32", 32.0), c("48", 48.0), c("64", 64.0), c("128", 128.0)], When::Now),
    untested("small_cull_threshold", "Small object cull size", "Size under which small objects are not drawn.", 0x55c, Kind::F32, &[c("0", 0.0), c("0.5", 0.5), c("1", 1.0), c("2", 2.0), c("4", 4.0)], When::Now),
    untested("max_tex_upgrades_per_frame", "Texture upgrades a frame", "Texture detail upgrades the streamer makes a frame at most.", 0x560, Kind::I32, &[c("1", 1.0), c("2", 2.0), c("5", 5.0), c("10", 10.0), c("20", 20.0), c("40", 40.0)], When::Now),
    untested("texture_streaming_quality", "Texture streaming quality", "Quality of texture streaming.", 0x564, Kind::I32, QUALITY, When::Now),
    untested("lens_flares_screen_res_div_exponent", "Lens flare resolution shift", "Resolution of lens flares, as a power-of-two division of the screen.", 0x568, Kind::I32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0), c("4", 4.0)], When::Now),
    untested("particle_lighting_quality", "Particle lighting quality", "Quality of the lighting of particles.", 0x578, Kind::I32, QUALITY, When::Reset),
    untested("ped_max_texture_quality", "People texture limit", "Highest texture quality of people.", 0x57c, Kind::I32, QUALITY, When::Now),
    untested("ped_prop_max_texture_quality", "People props texture limit", "Highest texture quality of people's props.", 0x580, Kind::I32, QUALITY, When::Now),
    untested("pom_quality", "Parallax occlusion quality", "Quality of parallax occlusion mapping.", 0x584, Kind::I32, QUALITY, When::Now),
    untested("rt_directional_shadows", "Ray-traced sun shadows", "Ray-traced shadows of the sun.", 0x588, Kind::I32, QUALITY, When::Now),
    untested("rt_local_shadows", "Ray-traced local shadows", "Ray-traced shadows of local lights.", 0x58c, Kind::I32, QUALITY, When::Now),
    untested("rt_lod_light_shadows", "Ray-traced distant lights", "Ray-traced shadows of distant lights.", 0x590, Kind::Bool, SWITCH, When::Now),
    untested("rt_dynamic_shadows", "Ray-traced moving shadows", "Ray-traced shadows of moving objects.", 0x591, Kind::Bool, SWITCH, When::Now),
    untested("shadow_alpha_shadow_quality", "See-through shadow quality", "Resolution of the shadows of see-through surfaces: low is a quarter, medium and ultra a half, high the full one.", 0x59c, Kind::I32, QUALITY, When::Now),
    untested("shadow_alpha_tinted_shadows", "Tinted see-through shadows", "Tinted shadows of see-through surfaces.", 0x5a0, Kind::Bool, SWITCH, When::Now),
    untested("shadow_grass_shadows", "Grass shadows", "Quality of grass shadows.", 0x5a4, Kind::I32, QUALITY, When::Now),
    untested("shadow_long_shadows", "Long shadows", "Long shadows.", 0x5a8, Kind::Bool, SWITCH, When::Now),
    untested("shadow_particle_shadows", "Particle shadows", "Shadows of particles.", 0x5a9, Kind::Bool, SWITCH, When::Now),
    untested("shadow_soft_shadows", "Soft shadows", "Soft shadows.", 0x5ac, Kind::I32, QUALITY, When::Reset),
    untested("sharpen_intensity", "Sharpening strength (adv.)", "A second sharpening strength, of the advanced part; no reader of it was found.", 0x5b4, Kind::F32, &[c("0", 0.0), c("0.25", 0.25), c("0.5", 0.5), c("0.75", 0.75), c("1", 1.0), c("1.25", 1.25), c("1.5", 1.5), c("2", 2.0)], When::Now),
    untested("ssro_sample_count", "Screen-space samples", "Samples of the screen-space reflection and occlusion.", 0x5b8, Kind::I32, &[c("1", 1.0), c("2", 2.0), c("4", 4.0), c("8", 8.0)], When::Now),
    untested("transfer_queues_enabled", "Transfer queues", "Lets the title use its transfer queues.", 0x5c4, Kind::Bool, SWITCH, When::Now),
    untested("tree_quality", "Tree quality", "Quality of trees.", 0x5c8, Kind::I32, QUALITY, When::Now),
    untested("tree_tessellation_enabled", "Tree tessellation", "Tessellation of trees is off by default. Enabling it can cause flickering trees and high GPU load. Restart required.", 0x5cc, Kind::Bool, SWITCH, When::Start("tessellation changes require a restart to avoid geometry corruption")),
    untested("imposter_quality", "Imposter quality", "Quality of imposters (flat stand-ins for distant objects).", 0x5d0, Kind::I32, QUALITY, When::Now),
    untested("vehicle_lod_bias", "Vehicle detail bias", "Detail bias of vehicles.", 0x5d4, Kind::F32, &[c("-1", -1.0), c("-0.5", -0.5), c("0", 0.0), c("0.5", 0.5), c("1", 1.0)], When::Now),
    untested("vehicle_max_texture_quality", "Vehicle texture limit", "Highest texture quality of vehicles.", 0x5d8, Kind::I32, QUALITY, When::Now),
    untested("vehicle_hd_count", "High-detail vehicles", "Vehicles in high detail at once.", 0x5dc, Kind::I32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0), c("4", 4.0), c("6", 6.0), c("8", 8.0)], When::Now),
    untested("volumetrics_lighting_quality", "Volumetric lighting quality", "Quality of the lighting of volumetric effects.", 0x5e0, Kind::I32, QUALITY, When::Reset),
    untested("volumetrics_raymarch_quality", "Volumetric ray-march quality", "Quality of the ray marching of volumetric effects.", 0x5e4, Kind::I32, QUALITY, When::Reset),
    untested("volumetrics_raymarch_resolution_unclamped", "Volumetric full resolution", "Ray marching of volumetric effects at an unclamped resolution.", 0x5e8, Kind::Bool, SWITCH, When::Reset),
    untested("water_lighting_quality", "Water lighting quality", "Quality of the lighting of water.", 0x5ec, Kind::I32, QUALITY, When::Reset),
    untested("water_reflection_res_x", "Water reflection width", "Width of the water reflection.", 0x5f0, Kind::I32, &[c("256", 256.0), c("512", 512.0), c("1024", 1024.0), c("2048", 2048.0)], When::Now),
    untested("water_reflection_res_y", "Water reflection height", "Height of the water reflection.", 0x5f4, Kind::I32, &[c("128", 128.0), c("256", 256.0), c("512", 512.0), c("1024", 1024.0)], When::Now),
    untested("water_reflection_ssr", "Water screen-space reflection", "Screen-space reflections on water.", 0x5f8, Kind::Bool, SWITCH, When::Now),
    untested("water_simulation_quality", "Water simulation quality", "Quality of the water simulation.", 0x604, Kind::I32, QUALITY, When::Reset),
    untested("water_surface_wave_sim_quality", "Water wave simulation", "Quality of the water surface wave simulation.", 0x608, Kind::I32, QUALITY, When::Now),
    untested("water_tessellation_quality", "Water tessellation", "Tessellation of water.", 0x60c, Kind::I32, QUALITY, When::Now),
    untested("weapon_max_texture_quality", "Weapon texture limit", "Highest texture quality of weapons.", 0x610, Kind::I32, QUALITY, When::Now),
    untested("world_height_shadow_quality", "Height-map shadow quality", "Quality of the world height-map shadows.", 0x614, Kind::F32, &[c("0", 0.0), c("1", 1.0), c("2", 2.0), c("3", 3.0)], When::Now),
    untested("map_msaa", "Map multisampling", "Multisampling of the map.", 0x618, Kind::Bool, SWITCH, When::Now),
    untested("vrs_enabled", "Variable-rate shading", "Variable-rate shading.", 0x619, Kind::Bool, SWITCH, When::Now),
    untested("timecycle_quality", "Time-of-day quality", "Quality of the time-of-day effects.", 0x61c, Kind::I32, QUALITY, When::Now),
    untested("manual_mip_bias", "Texture level bias", "Texture level bias added by hand (below 0 sharper, above 0 blurrier).", 0x620, Kind::F32, &[c("-2", -2.0), c("-1", -1.0), c("-0.5", -0.5), c("0", 0.0), c("0.5", 0.5), c("1", 1.0)], When::Now),
];

#[cfg(test)]
mod tests {
    use super::{Kind, QUALITY, SETTINGS, Setting, Target, When};

    fn option(key: &str) -> &'static Setting {
        SETTINGS.iter().find(|s| s.key == key).unwrap_or_else(|| panic!("{key} is not an option"))
    }

    #[test]
    fn the_hidden_lighting_and_raymarch_quality_fields_are_offered_at_the_title_offsets() {
        for (key, at) in [
            ("ambient_lighting_quality", 0x494),
            ("particle_lighting_quality", 0x578),
            ("volumetrics_raymarch_quality", 0x5e4),
        ] {
            let s = option(key);
            assert_eq!(s.target, Target::Field { at, kind: Kind::I32 }, "{key}");
            assert_eq!(s.choices, QUALITY, "{key}");
            assert_eq!(s.when, When::Reset, "{key}");
        }
    }

    #[test]
    fn no_two_options_share_a_block_field() {
        let mut fields: Vec<usize> = SETTINGS
            .iter()
            .filter_map(|s| match s.target {
                Target::Field { at, .. } => Some(at),
                _ => None,
            })
            .collect();
        let all = fields.len();
        fields.sort_unstable();
        fields.dedup();
        assert_eq!(fields.len(), all);
    }

    #[test]
    fn see_through_shadow_levels_keep_the_title_numbering() {
        let s = option("shadow_alpha_shadow_quality");
        let values: Vec<(&str, f64)> = s.choices.iter().map(|c| (c.text, c.value)).collect();
        assert_eq!(values, [("low", 0.0), ("medium", 1.0), ("high", 2.0), ("ultra", 3.0)]);
    }
}
