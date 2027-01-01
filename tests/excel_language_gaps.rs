//! Regression for the Excel settings and range aliases of the C header.
use std::{fs, path::Path};

#[test]
fn excel_settings_and_batch_exports_are_accounted_for() {
    // Given the C exports, When Office.js coverage is read, Then each task export has a function or alias.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("excel").is_dir() {
        println!("Excel sources absent from this package; repository coverage skipped");
        return;
    }
    let header =
        fs::read_to_string(root.join("capi/include/ricemath_blackhole.h")).expect("C header");
    let coverage =
        fs::read_to_string(root.join("docs/language-coverage.md")).expect("coverage table");
    let metadata =
        fs::read_to_string(root.join("excel/generated/functions.json")).expect("Excel metadata");
    let gaps =
        fs::read_to_string(root.join("tools/language_gaps/excel.txt")).expect("remaining gaps");
    let settings = [
        "apply_yaml",
        "default",
        "fingerprint",
        "get",
        "info",
        "info_count",
        "set",
        "set_fraction",
        "set_named",
        "validate",
    ];
    let mut checked = 0;
    for line in header.lines() {
        let Some(rest) = line.strip_prefix("int32_t rm_blackhole_") else {
            continue;
        };
        let name = rest.split('(').next().expect("export name");
        if !(name.ends_with("_with")
            || name.starts_with("batch_")
            || settings.iter().any(|s| name == format!("settings_{s}")))
        {
            continue;
        }
        let id = format!("\"id\": \"{}\"", name.to_uppercase());
        assert!(
            metadata.contains(&id) || coverage.contains(&format!("| excel | {name} |")),
            "unaccounted Excel export: {name}"
        );
        assert!(
            !gaps.lines().any(|gap| gap == name),
            "resolved export remains a gap: {name}"
        );
        checked += 1;
    }
    assert_eq!(checked, 62, "task exports checked");
}
