//! The table format of docs/benchmarks.md: the header of the measurements, one row for each call and size,
//! numbers or `none` in each time column, and the command that repeats the measurement.

const DOC: &str = include_str!("../docs/benchmarks.md");
const CALLS: [&str; 7] = [
    "horizon_radius_rg",
    "isco_radius_rg",
    "photon_orbit_radius_rg",
    "isco_efficiency",
    "orbital_frequency_hz",
    "gw_frequency_hz",
    "strain_amplitude_face_on",
];
const SIZES: [&str; 3] = ["64", "1000", "100000"];

fn rows() -> Vec<Vec<&'static str>> {
    let section = DOC
        .split("## Measurements")
        .nth(1)
        .expect("section Measurements");
    section
        .lines()
        .filter(|l| l.starts_with("| `"))
        .map(|l| l.trim_matches('|').split('|').map(str::trim).collect())
        .collect()
}

#[test]
fn table_has_header_and_command() {
    assert!(DOC.contains(
        "| Call | Elements | Plain loop (ns/element) | Scalar batch (ns/element) | SIMD batch (ns/element) |"
    ));
    assert!(DOC.contains("cargo bench --offline --locked --features simd --bench batch"));
    assert!(DOC.contains("Processor family:"));
    assert!(DOC.contains("Compiler: rustc"));
}

#[test]
fn table_has_a_row_for_each_call_and_size() {
    let rows = rows();
    assert_eq!(rows.len(), CALLS.len() * SIZES.len());
    for call in CALLS {
        for size in SIZES {
            let name = format!("`{call}`");
            assert!(
                rows.iter().any(|r| r[0] == name && r[1] == size),
                "missing row {call} {size}"
            );
        }
    }
}

#[test]
fn table_cells_are_numbers_or_none() {
    for r in rows() {
        assert_eq!(r.len(), 5, "{r:?}");
        for cell in &r[2..4] {
            assert!(cell.parse::<f64>().expect("number") > 0.0, "{r:?}");
        }
        assert!(
            r[4] == "none" || r[4].parse::<f64>().is_ok_and(|v| v > 0.0),
            "{r:?}"
        );
    }
}

#[test]
fn only_two_calls_have_a_simd_time() {
    for r in rows() {
        let has = r[4] != "none";
        assert_eq!(
            has,
            r[0] == "`horizon_radius_rg`" || r[0] == "`gw_frequency_hz`",
            "{r:?}"
        );
    }
}
