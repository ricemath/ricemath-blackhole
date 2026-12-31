//! The first Go gap packet records existing names and the documented batch policy.

use std::{fs, path::Path};

const NAMES: &[(&str, &str)] = &[
    (
        "accretion_bondi_accretion_rate_msun_yr_with",
        "BondiAccretionRateMsunYr",
    ),
    (
        "accretion_bondi_hoyle_lyttleton_rate_msun_yr_with",
        "BondiHoyleLyttletonRateMsunYr",
    ),
    ("accretion_bondi_radius_with", "BondiRadius"),
    ("accretion_disc_viscous_time_yr_with", "DiscViscousTimeYr"),
    (
        "accretion_eddington_accretion_rate_msun_yr_with",
        "EddingtonAccretionRateMsunYr",
    ),
    (
        "accretion_eddington_luminosity_erg_s_with",
        "EddingtonLuminosityErgS",
    ),
    ("accretion_thin_disc_flux_with", "ThinDiscFlux"),
    (
        "accretion_thin_disc_temperature_with",
        "ThinDiscTemperature",
    ),
    ("accretion_toomre_q_gas_with", "ToomreQGas"),
    ("binary_merger_time_yr_with", "MergerTimeYr"),
    (
        "binary_stellar_hardening_time_yr_with",
        "StellarHardeningTimeYr",
    ),
    ("gw_gw_frequency_hz_with", "GwFrequencyHz"),
    ("gw_strain_amplitude_face_on_with", "StrainAmplitudeFaceOn"),
    ("kerr_gravitational_radius_with", "GravitationalRadius"),
    ("kerr_orbital_frequency_hz_with", "OrbitalFrequencyHz"),
    (
        "kerr_radial_epicyclic_frequency_hz_with",
        "RadialEpicyclicFrequencyHz",
    ),
    (
        "kerr_vertical_epicyclic_frequency_hz_with",
        "VerticalEpicyclicFrequencyHz",
    ),
    ("orbit_orbital_period_yr_with", "OrbitalPeriodYr"),
    ("orbit_radial_velocity_km_s_with", "RadialVelocityKmS"),
    ("orbit_relativistic_redshift_with", "RelativisticRedshift"),
    ("orbit_roemer_delay_s_with", "RoemerDelayS"),
    (
        "orbit_schwarzschild_precession_rad_with",
        "SchwarzschildPrecessionRad",
    ),
    ("orbit_shapiro_delay_s_with", "ShapiroDelayS"),
    ("remnant_final_mass_fraction_with", "FinalMassFraction"),
    ("remnant_final_spin_aligned_with", "FinalSpinAligned"),
    ("remnant_final_spin_with", "FinalSpin"),
    ("remnant_qnm_frequency_hz", "QnmFrequencyHz"),
    (
        "remnant_qnm_frequency_hz_propagate",
        "QnmFrequencyHzPropagate",
    ),
    ("remnant_qnm_frequency_hz_u", "QnmFrequencyHzU"),
];

const BATCH: &[&str] = &[
    "batch_gw_frequency_hz_with",
    "batch_horizon_radius_rg",
    "batch_isco_efficiency",
    "batch_isco_radius_rg",
    "batch_orbital_frequency_hz_with",
    "batch_photon_orbit_radius_rg",
    "batch_strain_amplitude_face_on_with",
];

#[test]
fn go_packet_names_have_verified_mappings_or_batch_reasons() {
    // Given the Go gap packet, When reading coverage, Then every name has a verified Go name or the README batch reason.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("go").is_dir() {
        return;
    }
    let coverage =
        fs::read_to_string(root.join("docs/language-coverage.md")).expect("read coverage");
    let readme = fs::read_to_string(root.join("go/README.md")).expect("read Go page");
    let sources = fs::read_to_string(root.join("go/forms_gen.go")).expect("read generated forms")
        + &fs::read_to_string(root.join("go/remnant_qnm.go")).expect("read mode forms");
    let gaps = fs::read_to_string(root.join("tools/language_gaps/go.txt")).expect("read Go gaps");
    for &(name, target) in NAMES {
        assert!(
            coverage
                .lines()
                .any(|line| line == format!("| go | {name} | the name is {target} |")),
            "no mapping for {name}"
        );
        let prefix = format!("func {target}(");
        let declaration = sources
            .lines()
            .find(|line| line.starts_with(&prefix))
            .expect("mapped Go declaration");
        if name.ends_with("_with") {
            assert!(
                declaration.contains("settings ...*Settings"),
                "{name} needs optional settings"
            );
        }
        assert!(
            readme.contains(&format!("`{target}")),
            "Go page omits {target}"
        );
        assert!(
            !gaps.lines().any(|line| line == name),
            "{name} is still a gap"
        );
    }
    for &name in BATCH {
        let prefix = format!("- `{name}`: ");
        let reason = readme
            .lines()
            .find_map(|line| line.strip_prefix(&prefix))
            .expect("Go batch policy");
        assert!(
            coverage
                .lines()
                .any(|line| line == format!("| go | {name} | {reason} |")),
            "no batch reason for {name}"
        );
        assert!(
            !gaps.lines().any(|line| line == name),
            "{name} is still a gap"
        );
    }
}

#[test]
fn go_packet_replays_existing_forms_and_checks_header_coverage() {
    // Given the existing Go forms, When replayed, Then reference values and header coverage pass.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("go").is_dir() {
        return;
    }
    let out = std::process::Command::new("go")
        .args([
            "test",
            "-count=1",
            "-timeout=45s",
            "-run",
            "TestReplayReferenceData|TestQnmReplayAndInvalidInput|TestHeaderCoverage|TestFormsCoverTheHeader",
            ".",
        ])
        .current_dir(root.join("go"))
        .env("GOTOOLCHAIN", "local")
        .env("GOPROXY", "off")
        .output()
        .expect("run focused Go replay and coverage tests");
    assert!(
        out.status.success(),
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
}
