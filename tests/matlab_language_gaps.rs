//! The MATLAB task's eight C exports must be implemented or mapped to existing array functions.
use std::fs;
use std::path::Path;

#[test]
fn matlab_task_exports_have_no_remaining_gaps() {
    // Given the MATLAB checkout, when its generated gap list is read, then the task's exports are absent.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("matlab").is_dir() {
        eprintln!("skipped: MATLAB sources are absent from the package");
        return;
    }
    let gaps = root.join("tools/language_gaps/matlab.txt");
    let text = if gaps.is_file() {
        fs::read_to_string(gaps).expect("read MATLAB gap list")
    } else {
        String::new()
    };
    for name in [
        "batch_gw_frequency_hz_with",
        "batch_horizon_radius_rg",
        "batch_isco_efficiency",
        "batch_isco_radius_rg",
        "batch_orbital_frequency_hz_with",
        "batch_photon_orbit_radius_rg",
        "batch_strain_amplitude_face_on_with",
        "settings_validate",
    ] {
        assert!(!text.lines().any(|line| line == name), "MATLAB gap: {name}");
    }
}
