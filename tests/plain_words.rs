//! The public function explanations stay short and the coverage check detects faults.

use std::path::Path;
use std::process::Command;

#[test]
fn plain_words_page_has_short_distinct_explanations() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("docs/pages/plain-words/part-1.md").exists() {
        return; // the packaged crate has no docs folder
    }
    let page = std::fs::read_to_string(root.join("docs/pages/plain-words/part-1.md"))
        .expect("the first plain words page must exist");
    let additional = std::fs::read_to_string(root.join("docs/pages/plain-words/number-forms.md"))
        .expect("additional public number forms need explanations");
    let requested = "eddington_luminosity_erg_s eddington_accretion_rate_msun_yr thin_disc_flux
        thin_disc_temperature disc_viscous_time_yr toomre_q_gas bondi_radius bondi_eigenvalue
        bondi_accretion_rate_msun_yr bondi_hoyle_lyttleton_rate_msun_yr batch_kernel
        force_scalar_kernel chirp_mass_msun eccentricity_enhancement merger_time_yr
        merger_time_yr_with stellar_hardening_time_yr text apply_yaml apply_env_text
        apply_env_var from_yaml yaml fingerprint fraction gw_frequency_hz
        strain_amplitude_face_on background_characteristic_strain hellings_downs
        gravitational_radius gravitational_radius_with horizon_radius_rg isco_radius_rg
        photon_orbit_radius_rg orbit_specific_energy isco_efficiency orbital_frequency_hz
        orbital_frequency_hz_with radial_epicyclic_frequency_hz radial_epicyclic_frequency_hz_with
        vertical_epicyclic_frequency_hz vertical_epicyclic_frequency_hz_with
        spin_from_isco_efficiency orbital_period_yr eccentric_anomaly_rad true_anomaly_rad
        sky_offset_north_arcsec sky_offset_east_arcsec";
    for name in requested.split_whitespace() {
        assert!(
            page.contains(&format!("\n### {name}\n")),
            "missing requested text: {name}"
        );
    }
    let mut names = std::collections::BTreeSet::new();
    let mut paragraphs = std::collections::BTreeSet::new();
    for section in [&page, &additional]
        .into_iter()
        .flat_map(|text| text.split("\n### ").skip(1))
    {
        let (name, body) = section.split_once('\n').expect("a section has a body");
        assert!(names.insert(name), "repeated heading: {name}");
        let text = body
            .trim()
            .strip_prefix("**In plain words:** ")
            .expect("each section labels its explanation");
        assert!(!text.contains('\n'), "one paragraph: {name}");
        assert!(
            text.split_whitespace().count() <= 45,
            "too many words: {name}"
        );
        assert!(
            (2..=3).contains(&text.matches('.').count()),
            "short sentences: {name}"
        );
        assert!(
            [
                "Tells ",
                "Gives ",
                "Finds ",
                "Counts ",
                "Answers ",
                "Sets ",
                "Applies ",
                "Builds ",
                "Estimates "
            ]
            .iter()
            .any(|verb| text.starts_with(verb)),
            "start with a verb: {name}"
        );
        assert!(
            !text
                .chars()
                .any(|c| c.is_ascii_digit() || "`_=<>/".contains(c)),
            "plain words: {name}"
        );
        assert!(
            !text.to_lowercase().contains("compliant"),
            "plain language: {name}"
        );
        assert!(paragraphs.insert(text), "duplicate explanation: {name}");
    }
    assert_eq!(page.matches("\n### ").count(), 48);
}

#[test]
fn plain_words_checker_self_tests_and_repository_pass() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("docs/pages/plain-words/part-1.md").exists() {
        return; // the packaged crate has no docs folder
    }
    let output = Command::new("python3")
        .args(["-I", "tools/check_plain_words.py"])
        .current_dir(root)
        .output()
        .expect("run the plain words checker");
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
    assert!(String::from_utf8_lossy(&output.stdout).contains("check_plain_words: ok,"));
}

#[test]
fn later_texts_remain_deferred_and_check_is_in_gate() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("docs/pages/plain-words/part-1.md").exists() {
        return; // the packaged crate has no docs folder
    }
    let todo = std::fs::read_to_string(root.join("tools/plain-words-todo/2.txt"))
        .expect("the second row has a deferred list");
    let names: std::collections::BTreeSet<_> = todo.lines().collect();
    assert_eq!(names.len(), 48);
    assert_eq!(todo.lines().count(), 48);
    assert!(
        todo.lines()
            .all(|name| name.split_whitespace().count() == 1)
    );
    let gate =
        std::fs::read_to_string(root.join("tools/gate.sh")).expect("the project gate exists");
    assert!(gate.contains("for part in tools/gate.d/[0-9][0-9]-*.sh; do"));
    let output = Command::new("sh")
        .args([
            "-eu",
            "-c",
            "step() { :; }; . ./tools/gate.d/96-plain-words.sh",
        ])
        .current_dir(root)
        .output()
        .expect("run the plain words gate step");
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
    assert!(String::from_utf8_lossy(&output.stdout).contains("check_plain_words: ok,"));
}
