//! Compares the data files of `spec/` with the code. A test of the repository: not in the package.

use ricemath_blackhole::{Settings, named_set_value};
use std::fs;

fn read(path: &str) -> String {
    fs::read_to_string(format!("{}/{path}", env!("CARGO_MANIFEST_DIR"))).expect("data file")
}

fn rows(path: &str) -> Vec<Vec<String>> {
    read(path)
        .lines()
        .skip(1)
        .filter(|l| !l.trim().is_empty() && !l.starts_with('#'))
        .map(|l| l.split('\t').map(str::to_string).collect())
        .collect()
}

#[test]
fn constants_equal_their_lines() {
    let table = rows("spec/constants.tsv");
    assert_eq!(table.len(), 17);
    for r in &table {
        let got = named_set_value(&r[0], &r[1]).unwrap_or_else(|| panic!("no value for {}", r[1]));
        assert_eq!(
            got.value(),
            r[2].parse::<f64>().unwrap(),
            "value of {}",
            r[1]
        );
        assert_eq!(
            got.std_dev(),
            r[3].parse::<f64>().unwrap(),
            "sd of {}",
            r[1]
        );
        let key = format!("constants.{}", r[1]);
        assert_eq!(Settings::DEFAULT.get(&key).unwrap(), got);
    }
}

#[test]
fn settings_lines_equal_info() {
    let table = rows("spec/settings.tsv");
    let info = Settings::info();
    assert_eq!(table.len(), info.len());
    for (r, i) in table.iter().zip(info) {
        assert_eq!(r[0], i.key);
        assert!(r[1] == "set" || r[1] == "value", "kind of {}", r[0]);
        assert_eq!(r[4], i.unit);
        assert_eq!(r[7], i.citation);
        assert_eq!(r[8], i.locator);
        assert_eq!(r[9], i.text);
    }
    assert_eq!(table[0][2], Settings::DEFAULT.constants.key);
    assert_eq!(table[6][2], Settings::DEFAULT.density_boost.key);
    assert_eq!(table[7][2], Settings::DEFAULT.thermal_feedback.key);
    for r in table[1..].iter().filter(|r| r[1] == "value") {
        let want = Settings::DEFAULT.get(&r[0]).unwrap();
        assert_eq!(
            want.value(),
            r[2].parse::<f64>().unwrap_or_else(|_| fraction(&r[2])),
            "{}",
            r[0]
        );
        assert_eq!(want.std_dev(), r[3].parse::<f64>().unwrap(), "{}", r[0]);
    }
}

#[test]
fn shipped_sets_equal_their_lines() {
    let table = rows("spec/calibrations/shipped.tsv");
    assert_eq!(table.len(), 100);
    for r in &table {
        let got = named_set_value(&r[0], &r[1])
            .unwrap_or_else(|| panic!("no value for {} {}", r[0], r[1]));
        assert_eq!(
            got.value(),
            r[2].parse::<f64>().unwrap(),
            "{} {}",
            r[0],
            r[1]
        );
        assert_eq!(
            got.std_dev(),
            r[3].parse::<f64>().unwrap(),
            "{} {} sd",
            r[0],
            r[1]
        );
    }
    assert!(named_set_value("bs09_boost", "nope").is_none());
    assert!(named_set_value("nope", "slope").is_none());
}

fn fraction(text: &str) -> f64 {
    let (n, d) = text.split_once('/').expect("fraction");
    ricemath_blackhole::exact::fraction(n.parse().unwrap(), d.parse().unwrap()).unwrap()
}

fn unescape(t: &str) -> String {
    t.replace("\\n", "\n")
        .replace("\\r", "\r")
        .replace("\\t", "\t")
}

#[test]
fn config_cases_give_their_results() {
    let mut count = 0;
    for l in read("spec/config_cases.tsv")
        .lines()
        .filter(|l| !l.starts_with('#') && !l.is_empty())
    {
        let c: Vec<&str> = l.split('\t').collect();
        let (id, form, text, expect) = (c[0], c[1], unescape(c[2]), c[3]);
        let checks = c.get(4).copied().unwrap_or("");
        let mut s = Settings::DEFAULT;
        let result = if form == "yaml" {
            s.apply_yaml(&text)
        } else {
            s.apply_env_text(&text)
        };
        let words: Vec<&str> = expect.split(' ').collect();
        match (words[0], result) {
            ("ok", Ok(n)) => assert_eq!(n, words[1].parse::<usize>().unwrap(), "{id}"),
            ("error", Err(e)) => {
                assert_eq!(format!("{:?}", e.kind), words[1], "{id}");
                assert_eq!(e.line, words[2].parse::<u32>().unwrap(), "{id}");
            }
            (_, r) => panic!("{id}: expected {expect}, got {r:?}"),
        }
        for pair in checks.split(';').filter(|p| !p.is_empty()) {
            let (key, vs) = pair.split_once('=').unwrap();
            let (v, sd) = vs.split_once(' ').unwrap();
            let got = s.get(key).unwrap();
            assert_eq!(got.value(), v.parse::<f64>().unwrap(), "{id} {key}");
            assert_eq!(got.std_dev(), sd.parse::<f64>().unwrap(), "{id} {key} sd");
        }
        count += 1;
    }
    assert_eq!(count, 41);
}
