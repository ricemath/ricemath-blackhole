//! Writes the bits of the Rust calls for `tools/wasm_replay.mjs`: the plain and `_u` calls for each row of
//! `tests/data/*.tsv` and the results of `spec/config_cases.tsv`. Usage: `dump_bits <repository root>`.
//! Each line is `key<TAB>bits`; a double is 16 hex digits (its bits), an error is `E<status>`.

#![expect(
    clippy::expect_used,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::indexing_slicing,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::print_stdout,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::std_instead_of_core,
    reason = "test and example code: the lint is normal here"
)]

use ricemath_blackhole::{QuasinormalMode, Settings, remnant};
use ricemath_blackhole_wasm::{NATIVE_PLAIN, NATIVE_U};
use std::fmt::Write as _;

fn num(t: &str) -> f64 {
    match t {
        "inf" => f64::INFINITY,
        "-inf" => f64::NEG_INFINITY,
        "nan" => f64::NAN,
        _ => t.parse().unwrap_or(f64::NAN),
    }
}

fn bits(x: f64) -> String {
    format!("{:016x}", x.to_bits())
}

fn data_rows(root: &str, out: &mut String) {
    let mut files: Vec<_> = std::fs::read_dir(format!("{root}/tests/data"))
        .expect("tests/data")
        .map(|e| e.expect("entry").path())
        .collect();
    files.sort();
    for f in files {
        let stem = f
            .file_stem()
            .and_then(|s| s.to_str())
            .unwrap_or("")
            .to_string();
        if stem == "plain_api" {
            continue; // the pins of tests/plain_api.rs have another form
        }
        for line in std::fs::read_to_string(&f).expect("read").lines().skip(1) {
            let c: Vec<&str> = line.split('\t').collect();
            let x: Vec<f64> = c[1..5]
                .iter()
                .filter(|t| !t.is_empty())
                .map(|t| num(t))
                .collect();
            let key = format!("{stem}_{}", c[0]);
            let key_line = format!("{stem}\t{}\t{}", c[0], c[1..5].join("\t"));
            if let Some(((), call)) = NATIVE_PLAIN
                .iter()
                .find(|(n, a, _)| *n == key && *a == x.len())
                .map(|(_, _, c)| ((), c))
            {
                let r = call(&x).map_or_else(
                    |e| format!("E{}", ricemath_blackhole_wasm::status_of(&e)),
                    bits,
                );
                let _ = writeln!(out, "plain\t{key_line}\t{r}");
                let sd: Vec<f64> = x.iter().map(|v| v.abs() * 0.01).collect();
                if let Some(u) = NATIVE_U
                    .iter()
                    .find(|(n, a, _)| *n == key && *a == x.len())
                    .map(|(_, _, c)| c)
                {
                    let r = u(&x, &sd).map_or_else(
                        |_| "E".to_string(),
                        |(v, s)| format!("{} {}", bits(v), bits(s)),
                    );
                    let _ = writeln!(out, "u\t{key_line}\t{r}");
                }
            } else if let Some((name, mode)) = c[0].split_once(':') {
                let m = QuasinormalMode::by_key(mode).expect("mode");
                let r = match name {
                    "qnm_frequency_hz" => remnant::qnm_frequency_hz(&m, x[0], x[1]),
                    "qnm_quality_factor" => remnant::qnm_quality_factor(&m, x[0]),
                    _ => continue,
                };
                let r = r.map_or_else(
                    |e| format!("E{}", ricemath_blackhole_wasm::status_of(&e)),
                    bits,
                );
                let _ = writeln!(out, "plain\t{key_line}\t{r}");
            }
        }
    }
}

fn config_rows(root: &str, out: &mut String) {
    let text = std::fs::read_to_string(format!("{root}/spec/config_cases.tsv")).expect("cases");
    for l in text
        .lines()
        .filter(|l| !l.starts_with('#') && !l.is_empty())
    {
        let c: Vec<&str> = l.split('\t').collect();
        let t = c[2]
            .replace("\\n", "\n")
            .replace("\\r", "\r")
            .replace("\\t", "\t");
        let mut s = Settings::DEFAULT;
        let r = if c[1] == "yaml" {
            s.apply_yaml(&t)
        } else {
            s.apply_env_text(&t)
        };
        let res = match r {
            Ok(n) => format!("ok {n}"),
            Err(e) => format!("error {:?} {}", e.kind, e.line),
        };
        let mut checks = String::new();
        for pair in c
            .get(4)
            .copied()
            .unwrap_or("")
            .split(';')
            .filter(|p| !p.is_empty())
        {
            let key = pair.split_once('=').map_or(pair, |p| p.0);
            let m = s.get(key).expect("key");
            let _ = write!(checks, "{key}={} {};", bits(m.value()), bits(m.std_dev()));
        }
        let _ = writeln!(
            out,
            "config\t{}\t{res}\t{:016x}\t{checks}",
            c[0],
            s.fingerprint()
        );
    }
}

fn main() {
    let root = std::env::args().nth(1).unwrap_or_else(|| ".".to_string());
    let mut out = String::new();
    data_rows(&root, &mut out);
    config_rows(&root, &mut out);
    print!("{out}");
}
