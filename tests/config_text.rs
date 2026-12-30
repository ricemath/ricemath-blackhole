//! Tests of the config text: error ranges, atomic apply, written text, fingerprint, and the types.

use ricemath_blackhole::{
    ConfigErrorKind as K, Measured, Settings, Unavailable, Uncertain, UncertainError, Warning,
    WarningKind, linear_from_log10, log10_from_linear,
};

fn fail(text: &str) -> ricemath_blackhole::ConfigError {
    let mut s = Settings::DEFAULT;
    let e = s.apply_yaml(text).unwrap_err();
    assert_eq!(s, Settings::DEFAULT, "settings changed by an error");
    e
}

fn check(text: &str, kind: K, line: u32, wrong: &str) {
    let e = fail(text);
    assert_eq!((e.kind, e.line), (kind, line), "{text:?}");
    assert_eq!(&text[e.start as usize..e.end as usize], wrong, "{text:?}");
}

#[test]
fn each_kind_names_line_and_byte_range() {
    let h = "blackhole:\n";
    check(
        &format!("{h}  constants.gravity: 1\n"),
        K::UnknownKey,
        2,
        "constants.gravity",
    );
    check(&format!("{h}  constants: nope\n"), K::UnknownSet, 2, "nope");
    check(
        &format!("{h}  constants.speed_of_light: fast\n"),
        K::BadNumber,
        2,
        "fast",
    );
    check(
        &format!("{h}  constants.speed_of_light: -5\n"),
        K::OutOfRange,
        2,
        "-5",
    );
    check(
        &format!("{h}  constants.speed_of_light_sd: -1\n"),
        K::NegativeStdDev,
        2,
        "-1",
    );
    check(
        &format!("{h}  constants.speed_of_light 3\n"),
        K::BadSyntax,
        2,
        "constants.speed_of_light 3",
    );
    check(
        &format!("{h}  constants:\n    set:\n      deep: 1\n"),
        K::TooDeep,
        4,
        "deep: 1",
    );
    check(
        &format!("{h}  constants.parsec: 1\n  constants.parsec: 2\n"),
        K::DuplicateKey,
        3,
        "constants.parsec",
    );
    check(
        "blackhole:\n  constants: codata2022_iau2015\nblackhole:\n",
        K::DuplicateSection,
        3,
        "blackhole",
    );
    check(&format!("{h}  constants: [a]\n"), K::NotSupported, 2, "[a]");
}

#[test]
fn bad_values_with_a_valid_line_change_nothing() {
    let text = "blackhole:\n  constants.speed_of_light: 3e8\n  constants.parsec: 0\n";
    let e = fail(text);
    assert_eq!((e.kind, e.line), (K::OutOfRange, 3));
}

#[test]
fn written_text_reads_back_equal() {
    let mut s = Settings::DEFAULT;
    s.apply_yaml(
        "blackhole:\n  constants.speed_of_light: 3e8\n  constants.proton_mass_sd: 1e-40\n",
    )
    .unwrap();
    let text = s.yaml().to_string();
    let back = Settings::from_yaml(&text).unwrap();
    assert_eq!(back, s);
    assert_eq!(back.fingerprint(), s.fingerprint());
    assert_ne!(s.fingerprint(), Settings::DEFAULT.fingerprint());
    let d = Settings::DEFAULT.yaml().to_string();
    assert_eq!(Settings::from_yaml(&d).unwrap(), Settings::DEFAULT);
}

#[test]
fn set_and_set_named_and_validate() {
    let mut s = Settings::DEFAULT;
    s.set("constants.parsec", Measured::new(1.0, 0.5).unwrap())
        .unwrap();
    assert_eq!(s.get("constants.parsec_sd").unwrap().value(), 0.5);
    assert_eq!(
        s.set("constants.parsec", Measured::exact(f64::NAN))
            .unwrap_err()
            .kind,
        K::OutOfRange
    );
    assert_eq!(
        s.set("constants.nope", Measured::exact(1.0))
            .unwrap_err()
            .kind,
        K::UnknownKey
    );
    assert_eq!(
        s.set_named("constants", "x").unwrap_err().kind,
        K::UnknownSet
    );
    s.set_named("constants", "codata2022_iau2015").unwrap();
    assert_eq!(s, Settings::DEFAULT);
    s.constants.parsec = Measured::exact(-1.0);
    assert!(s.validate().is_err());
}

#[test]
fn env_variables() {
    let mut s = Settings::DEFAULT;
    assert!(!s.apply_env_var("PATH", "/bin").unwrap());
    assert!(
        s.apply_env_var("RICEMATH_BLACKHOLE_CONSTANTS__PARSEC", "2")
            .unwrap()
    );
    assert_eq!(s.constants.parsec.value(), 2.0);
    assert!(s.apply_env_var("RICEMATH_BLACKHOLE_NOPE", "2").is_err());
}

#[test]
fn solar_mass_follows_from_the_parameter() {
    let c = Settings::DEFAULT.constants;
    let m = c.solar_mass();
    assert_eq!(
        m.value(),
        c.solar_mass_parameter.value() / c.gravitational_constant.value()
    );
    let rel = c.gravitational_constant.std_dev() / c.gravitational_constant.value();
    assert!((m.std_dev() / m.value() - rel).abs() < 1e-12);
}

#[test]
fn uncertain_types() {
    assert_eq!(
        Measured::new(1.0, -1.0).unwrap_err().to_string(),
        "std_dev is negative, infinite or NaN"
    );
    assert!(Measured::new(1.0, f64::INFINITY).is_err());
    let w = Warning {
        kind: WarningKind::OutsideCalibration,
        input: "mass",
    };
    let u = Uncertain {
        value: 1.0,
        std_dev: 0.5,
        warning: Some(w),
    };
    assert_eq!(
        u.to_string(),
        "1 +/- 0.5 (warning: outside_calibration: mass)"
    );
    let e = UncertainError::Unavailable(Unavailable { reason: "seam" });
    assert_eq!(e.to_string(), "unavailable: seam");
    let (v, lo, hi) = linear_from_log10(Measured::new(2.0, 0.3).unwrap());
    assert!(lo < v && v < hi);
    let back = log10_from_linear(Measured::new(100.0, 10.0).unwrap()).unwrap();
    assert!((back.value() - 2.0).abs() < 1e-12);
    assert!(log10_from_linear(Measured::exact(0.0)).is_err());
}
