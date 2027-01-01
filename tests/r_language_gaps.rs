//! Coverage of the eight R interface gaps in LIB-LNG-06.

use std::{fs, path::Path};

#[test]
fn r_batch_and_validation_gaps_are_closed() {
    // Given the source checkout, When coverage is inspected, Then each named R gap is closed.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("r").is_dir() || !root.join("tools/language_gaps").is_dir() {
        eprintln!("skipped R coverage: repository folders are absent");
        return;
    }
    let gaps = fs::read_to_string(root.join("tools/language_gaps/r.txt")).unwrap_or_default();
    let coverage = fs::read_to_string(root.join("docs/language-coverage.md"))
        .expect("read language coverage table");
    let exports = fs::read_to_string(root.join("r/NAMESPACE")).expect("read R exports");
    for (c_name, r_name) in [
        ("batch_gw_frequency_hz_with", "gw_gw_frequency_hz"),
        ("batch_horizon_radius_rg", "kerr_horizon_radius_rg"),
        ("batch_isco_efficiency", "kerr_isco_efficiency"),
        ("batch_isco_radius_rg", "kerr_isco_radius_rg"),
        (
            "batch_orbital_frequency_hz_with",
            "kerr_orbital_frequency_hz",
        ),
        (
            "batch_photon_orbit_radius_rg",
            "kerr_photon_orbit_radius_rg",
        ),
        (
            "batch_strain_amplitude_face_on_with",
            "gw_strain_amplitude_face_on",
        ),
    ] {
        assert!(!gaps.lines().any(|line| line == c_name), "R gap: {c_name}");
        assert!(coverage.contains(&format!("| r | {c_name} | the name is {r_name} |")));
        assert!(exports.contains(&format!("export({r_name})")));
    }
    assert!(!gaps.lines().any(|line| line == "settings_validate"));
    assert!(exports.contains("export(settings_validate)"));
}
