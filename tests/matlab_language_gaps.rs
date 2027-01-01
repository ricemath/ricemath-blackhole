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
    let coverage = fs::read_to_string(root.join("docs/language-coverage.md"))
        .expect("read language coverage mappings");
    let mut mapped = 0;
    for line in coverage
        .lines()
        .filter(|line| line.starts_with("| matlab | batch_"))
    {
        let reason = line.split('|').nth(3).expect("mapping reason").trim();
        let target = reason
            .strip_prefix("the name is ricemath.blackhole.")
            .expect("MATLAB mapping names its public package function");
        assert!(
            root.join("matlab/+ricemath/+blackhole")
                .join(format!("{target}.m"))
                .is_file(),
            "mapped MATLAB function is absent: {target}"
        );
        mapped += 1;
    }
    assert_eq!(mapped, 7, "all seven batch exports have explicit mappings");
    assert!(
        root.join("matlab/+ricemath/+blackhole/settings_validate.m")
            .is_file()
    );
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
