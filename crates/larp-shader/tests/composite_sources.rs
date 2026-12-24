use larp_shader::emit::hdr_join::{
    BLITS, CALIBRATION, LATE_COMPOSITES, LUT_BAKERS, PROGRAMS, SCREENSHOTS, UI_BLITS, UI_BLURS,
};
use std::path::Path;

fn composite_variants() -> Vec<String> {
    let path = Path::new(env!("CARGO_MANIFEST_DIR")).join("../larp-gpu/src/tonemap.rs");
    let text = std::fs::read_to_string(path).unwrap();
    let list = text
        .split("COMPOSITE_VARIANTS: &[&str] = &[")
        .nth(1)
        .expect("the composite list");
    let list = list.split("];").next().unwrap();
    let hashes: Vec<String> = list
        .split('"')
        .skip(1)
        .step_by(2)
        .map(str::to_owned)
        .collect();
    assert!(!hashes.is_empty(), "no composite variants listed");
    for hash in &hashes {
        assert!(
            hash.len() == 16 && hash.bytes().all(|b| b.is_ascii_hexdigit()),
            "{hash}"
        );
    }
    hashes
}

fn includes(source: &str) -> Vec<&str> {
    source
        .lines()
        .filter_map(|line| line.trim().strip_prefix("#include \""))
        .filter_map(|rest| rest.split_once('"').map(|(name, _)| name))
        .collect()
}

fn check_includes(path: &Path, checked: &mut std::collections::HashSet<std::path::PathBuf>) {
    let path = path
        .canonicalize()
        .unwrap_or_else(|e| panic!("{}: {e}", path.display()));
    if checked.insert(path.clone()) {
        let source = std::fs::read_to_string(&path).unwrap();
        for name in includes(&source) {
            check_includes(&path.parent().unwrap().join(name), checked);
        }
    }
}

#[test]
fn runtime_hdr_covers_the_composites_and_output_blits() {
    let mut expected: Vec<_> = composite_variants()
        .iter()
        .map(|hash| u64::from_str_radix(hash, 16).unwrap())
        .collect();
    expected.sort_unstable();
    let mut actual = PROGRAMS.to_vec();
    actual.sort_unstable();
    assert_eq!(actual.len(), 12);
    assert_eq!(actual, expected);
    assert_eq!(BLITS, &[0x76cf21306691cd0c, 0x6c948c6e56430fb7]);
    assert_eq!(LUT_BAKERS, &[0x9cf35ba02ea589f6, 0x56a4ccd7485ca6c1]);
    assert_eq!(UI_BLITS, &[0x6cf64d35bc433830]);
    assert_eq!(CALIBRATION, &[0xef40c3effec760ba]);
    assert_eq!(SCREENSHOTS, &[0x6cabb2ec53ed114d]);
    assert_eq!(UI_BLURS, &[0xa2530e1f5fec64a3, 0xb70bf4564303b0ee]);
    assert_eq!(LATE_COMPOSITES, &[0x5b9ee9555f84d178]);

    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../shaders/hdr");
    for probe in [
        "join_probe.hlsl",
        "lut_join_probe.hlsl",
        "calibration_join_probe.hlsl",
        "screenshot_join_probe.hlsl",
        "blur_join_probe.hlsl",
        "sdr_encode_probe.hlsl",
        "sdr_decode_probe.hlsl",
        "footage_join_probe.hlsl",
        "footage_ictcp_probe.hlsl",
    ] {
        check_includes(&dir.join(probe), &mut Default::default());
    }
    for (name, body) in [
        ("hdr_join.ll", include_str!("../src/emit/join/hdr_join.ll")),
        ("hdr_lut_join.ll", include_str!("../src/emit/join/hdr_lut_join.ll")),
        (
            "hdr_calibration_join.ll",
            include_str!("../src/emit/join/hdr_calibration_join.ll"),
        ),
        (
            "hdr_screenshot_join.ll",
            include_str!("../src/emit/join/hdr_screenshot_join.ll"),
        ),
        ("hdr_blur_join.ll", include_str!("../src/emit/join/hdr_blur_join.ll")),
        (
            "hdr_sdr_encode.ll",
            include_str!("../src/emit/join/hdr_sdr_encode.ll"),
        ),
        (
            "hdr_sdr_decode.ll",
            include_str!("../src/emit/join/hdr_sdr_decode.ll"),
        ),
        (
            "hdr_footage_join.ll",
            include_str!("../src/emit/join/hdr_footage_join.ll"),
        ),
        (
            "hdr_footage_ictcp.ll",
            include_str!("../src/emit/join/hdr_footage_ictcp.ll"),
        ),
    ] {
        assert!(body.lines().next().unwrap().contains("-HV 2021 -O3 -Gis"), "{name}");
        assert!(!body.contains(" fast "), "{name}");
        assert!(!body.contains("alloca"), "{name}");
        assert!(!body.contains("getelementptr"), "{name}");
    }
}
