//! Tests of `batch`: fixture rows from tests/data, lengths around the chunk size, invalid elements and
//! length errors. Results are compared with `to_bits`.

use ricemath_blackhole::batch::{self, BatchError};
use ricemath_blackhole::{Error, Settings, gw, kerr};

const KERR: &str = include_str!("data/kerr.tsv");
const BINARY: &str = include_str!("data/binary.tsv");

fn num(t: &str) -> f64 {
    match t {
        "inf" => f64::INFINITY,
        "-inf" => f64::NEG_INFINITY,
        _ => t.parse().unwrap(),
    }
}

/// Input columns of the rows of one function in a fixture file.
fn rows(data: &str, name: &str, n: usize) -> Vec<Vec<f64>> {
    let mut cols = vec![Vec::new(); n];
    for line in data.lines().filter(|l| l.split('\t').next() == Some(name)) {
        let f: Vec<&str> = line.split('\t').collect();
        for (i, c) in cols.iter_mut().enumerate() {
            c.push(num(f[1 + i]));
        }
    }
    assert!(!cols[0].is_empty(), "no fixture rows for {name}");
    cols
}

fn same(got: f64, want: &Result<f64, Error>) -> bool {
    match want {
        Ok(v) => got.to_bits() == v.to_bits(),
        Err(_) => got.is_nan(),
    }
}

type One = fn(&[f64], &mut [f64]) -> Result<(), BatchError>;
type Plain = fn(f64) -> Result<f64, Error>;

#[test]
fn spin_functions_match_fixture_rows() {
    let list: [(&str, One, Plain); 4] = [
        (
            "horizon_radius_rg",
            batch::horizon_radius_rg_batch,
            kerr::horizon_radius_rg,
        ),
        (
            "isco_radius_rg",
            batch::isco_radius_rg_batch,
            kerr::isco_radius_rg,
        ),
        (
            "photon_orbit_radius_rg",
            batch::photon_orbit_radius_rg_batch,
            kerr::photon_orbit_radius_rg,
        ),
        (
            "isco_efficiency",
            batch::isco_efficiency_batch,
            kerr::isco_efficiency,
        ),
    ];
    for (name, b, f) in list {
        let c = rows(KERR, name, 1);
        let mut out = vec![0.0; c[0].len()];
        let _ = b(&c[0], &mut out);
        for (x, o) in c[0].iter().zip(&out) {
            assert!(same(*o, &f(*x)), "{name} at {x}");
        }
    }
}

#[test]
fn orbital_frequency_matches_fixture_rows() {
    let c = rows(KERR, "orbital_frequency_hz", 3);
    let s = &Settings::DEFAULT;
    let mut out = vec![0.0; c[0].len()];
    let _ = batch::orbital_frequency_hz_batch(s, &c[0], &c[1], &c[2], &mut out);
    for i in 0..out.len() {
        let w = kerr::orbital_frequency_hz_with(s, c[0][i], c[1][i], c[2][i]);
        assert!(same(out[i], &w), "row {i}");
    }
}

#[test]
fn gw_functions_match_fixture_rows() {
    let s = &Settings::DEFAULT;
    let c = rows(BINARY, "gw_frequency_hz", 2);
    let mut out = vec![0.0; c[0].len()];
    batch::gw_frequency_hz_batch(s, &c[0], &c[1], &mut out).unwrap();
    for i in 0..out.len() {
        assert!(same(out[i], &gw::gw_frequency_hz_with(s, c[0][i], c[1][i])));
    }
    let c = rows(BINARY, "strain_amplitude_face_on", 3);
    let mut out = vec![0.0; c[0].len()];
    batch::strain_amplitude_face_on_batch(s, &c[0], &c[1], &c[2], &mut out).unwrap();
    for i in 0..out.len() {
        let w = gw::strain_amplitude_face_on_with(s, c[0][i], c[1][i], c[2][i]);
        assert!(same(out[i], &w));
    }
}

#[test]
fn lengths_around_the_chunk_size() {
    for n in [0usize, 1, 63, 64, 65, 200] {
        let spin: Vec<f64> = (0..n)
            .map(|i| -0.99 + 1.98 * f64::from(u32::try_from(i).unwrap()) / 200.0)
            .collect();
        let mut out = vec![7.0; n];
        batch::isco_radius_rg_batch(&spin, &mut out).unwrap();
        for i in 0..n {
            assert_eq!(
                out[i].to_bits(),
                kerr::isco_radius_rg(spin[i]).unwrap().to_bits()
            );
        }
        let m = vec![10.0; n];
        let r = vec![8.0; n];
        let mut o3 = vec![0.0; n];
        batch::orbital_frequency_hz_batch(&Settings::DEFAULT, &m, &spin, &r, &mut o3).unwrap();
        for i in 0..n {
            let w = kerr::orbital_frequency_hz(10.0, spin[i], 8.0).unwrap();
            assert_eq!(o3[i].to_bits(), w.to_bits());
        }
    }
}

#[test]
fn invalid_element_gets_nan_and_first_index_is_returned() {
    for bad in [f64::NAN, f64::INFINITY, 2.0] {
        for pos in [0usize, 64, 130] {
            let mut spin = vec![0.5; 200];
            spin[pos] = bad;
            spin[199] = 9.0;
            let mut out = vec![0.0; 200];
            let e = batch::horizon_radius_rg_batch(&spin, &mut out).unwrap_err();
            let plain = kerr::horizon_radius_rg(bad).unwrap_err();
            assert_eq!(
                e,
                BatchError::Element {
                    index: pos,
                    error: plain
                }
            );
            for (i, o) in out.iter().enumerate() {
                if i == pos || i == 199 {
                    assert!(o.is_nan());
                } else {
                    assert_eq!(o.to_bits(), kerr::horizon_radius_rg(0.5).unwrap().to_bits());
                }
            }
        }
    }
}

#[test]
fn length_errors_write_nothing() {
    let s = &Settings::DEFAULT;
    let mut out = [1.5; 3];
    let e = batch::horizon_radius_rg_batch(&[0.0; 2], &mut out).unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "out",
            expected: 2,
            found: 3
        }
    );
    assert_eq!(out, [1.5; 3]);

    let mut out = [1.5; 2];
    let e = batch::gw_frequency_hz_batch(s, &[1.0; 2], &[0.0; 1], &mut out).unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "redshift",
            expected: 2,
            found: 1
        }
    );
    let e = batch::gw_frequency_hz_batch(s, &[1.0; 2], &[0.0; 2], &mut [1.5; 4]).unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "out",
            expected: 2,
            found: 4
        }
    );

    let e = batch::orbital_frequency_hz_batch(s, &[1.0; 2], &[0.0; 3], &[6.0; 2], &mut out)
        .unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "spin",
            expected: 2,
            found: 3
        }
    );
    let e = batch::orbital_frequency_hz_batch(s, &[1.0; 2], &[0.0; 2], &[6.0; 5], &mut out)
        .unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "radius_rg",
            expected: 2,
            found: 5
        }
    );

    let e = batch::strain_amplitude_face_on_batch(s, &[1.0; 2], &[1.0; 2], &[1.0; 1], &mut out)
        .unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "distance_mpc",
            expected: 2,
            found: 1
        }
    );
    let e = batch::strain_amplitude_face_on_batch(s, &[1.0; 2], &[1.0; 0], &[1.0; 2], &mut out)
        .unwrap_err();
    assert_eq!(
        e,
        BatchError::Length {
            argument: "gw_frequency_hz",
            expected: 2,
            found: 0
        }
    );
    assert_eq!(out, [1.5; 2]);
}

#[test]
fn kernel_name_and_display() {
    let name = batch::batch_kernel();
    assert!(name == "scalar" || name == "avx2" || name == "neon");
    #[cfg(not(feature = "simd"))]
    assert_eq!(name, "scalar");
    let e = BatchError::Length {
        argument: "out",
        expected: 2,
        found: 3,
    };
    assert_eq!(e.to_string(), "slice `out` has length 3, expected 2");
}
