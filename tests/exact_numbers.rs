//! Reference values of `spec/exact.md`, written by `tools/oracle/exact_numbers.py`.

use ricemath_blackhole::{Settings, exact::fraction};
use std::process::Command;

fn fixture() -> Vec<Vec<String>> {
    let text = include_str!("fixtures/exact_numbers.tsv");
    text.lines()
        .skip(1)
        .map(|l| l.split('\t').map(str::to_string).collect())
        .collect()
}

fn bits(c: &[String]) -> u64 {
    u64::from_str_radix(&c[4], 16).unwrap()
}

#[test]
fn fraction_gives_the_bits_of_each_line() {
    let rows = fixture();
    let mut count = 0;
    for c in rows.iter().filter(|c| c[0] == "fraction") {
        let v = fraction(c[2].parse().unwrap(), c[3].parse().unwrap()).unwrap();
        assert_eq!(v.to_bits(), bits(c), "{}", c[1]);
        count += 1;
    }
    assert_eq!(count, 14);
}

#[test]
fn defaults_of_computed_constants_have_the_bits() {
    let k = &Settings::DEFAULT.constants;
    for c in fixture().iter().filter(|c| c[0] == "constant") {
        let got = match c[1].as_str() {
            "stefan_boltzmann_constant" => k.stefan_boltzmann_constant.value(),
            "parsec" => k.parsec.value(),
            other => panic!("{other}"),
        };
        assert_eq!(got.to_bits(), bits(c), "{}", c[1]);
    }
}

#[test]
fn fraction_refuses() {
    assert_eq!(fraction(1, 0), None);
    assert_eq!(fraction(1, -2), None);
    assert_eq!(fraction(-1, 0), None);
    assert_eq!(fraction(i64::MIN, 1), None);
    assert_eq!(fraction(1, (1 << 53) + 1), None);
    assert_eq!(fraction(-((1 << 53) + 1), 1), None);
    assert!(fraction(-(1 << 53), 1).is_some());
}

#[test]
fn set_fraction_cases() {
    let key = "constants.gravitational_constant";
    let mut s = Settings::DEFAULT;
    s.set_fraction(key, 1, 3).unwrap();
    assert_eq!(
        s.get(key).unwrap().value().to_bits(),
        (1.0_f64 / 3.0).to_bits()
    );
    assert_eq!(s.get(key).unwrap().std_dev(), 0.0);
    let before = s;
    assert!(s.set_fraction(key, 1, 0).is_err());
    assert!(s.set_fraction("constants.nope", 1, 3).is_err());
    assert!(s.set_fraction(key, -1, 3).is_err());
    assert_eq!(s, before);
}

#[test]
fn written_text_uses_fractions() {
    let key = "constants.gravitational_constant";
    for (n, d, text) in [
        (1, 3, "1/3"),
        (743, 336, "743/336"),
        (46, 25515, "46/25515"),
    ] {
        let mut s = Settings::DEFAULT;
        s.set_fraction(key, n, d).unwrap();
        let out = s.yaml().to_string();
        assert!(
            out.contains(&format!("gravitational_constant: {text}  #")),
            "{out}"
        );
        let back = Settings::from_yaml(&out).unwrap();
        assert_eq!(
            back.get(key).unwrap().value().to_bits(),
            s.get(key).unwrap().value().to_bits()
        );
        assert_eq!(back, s);
    }
    for (n, d, text) in [(1, 10, "0.1"), (691, 100, "6.91")] {
        let mut t = Settings::DEFAULT;
        t.set_fraction("constants.proton_mass", n, d).unwrap();
        let out = t.yaml().to_string();
        assert!(out.contains(&format!("proton_mass: {text}  #")), "{out}");
        assert_eq!(Settings::from_yaml(&out).unwrap(), t);
    }
    // A negative fraction is out of range for each key, so -1/5 is only in the fixture.
    let mut t = Settings::DEFAULT;
    t.set_fraction("constants.proton_mass", 1, 3).unwrap();
    t.set(
        "constants.proton_mass_sd",
        ricemath_blackhole::Measured::exact(0.5),
    )
    .unwrap();
    let out = t.yaml().to_string();
    assert!(out.contains("proton_mass: 0.3333333333333333  #"), "{out}");
    assert_eq!(Settings::from_yaml(&out).unwrap(), t);
}

#[test]
fn the_check_names_file_line_and_literal() {
    let dir = std::env::temp_dir().join(format!("exact_check_{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let file = dir.join("sample.rs");
    std::fs::write(&file, "fn f() -> f64 {\n    0.3333333333333333\n}\n").unwrap();
    let script = concat!(env!("CARGO_MANIFEST_DIR"), "/tools/check_exact_numbers.py");
    let run = Command::new("python3")
        .args(["-I", script, "--file"])
        .arg(&file)
        .output();
    let _ = std::fs::remove_dir_all(&dir);
    let Ok(run) = run else { return };
    assert!(!run.status.success());
    let err = String::from_utf8_lossy(&run.stderr);
    assert!(
        err.contains("sample.rs:2:") && err.contains("0.3333333333333333"),
        "{err}"
    );
}
