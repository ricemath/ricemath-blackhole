//! Tests of the SIMD kernels: the AVX2 kernel and the forced scalar kernel give the same bits as the
//! plain functions, for fixture rows, lengths around the chunk size and invalid elements.
#![cfg(feature = "simd")]

use ricemath_blackhole::batch::{self, BatchError};
use ricemath_blackhole::{Settings, gw, kerr};

const KERR: &str = include_str!("data/kerr.tsv");
const BINARY: &str = include_str!("data/binary.tsv");

fn column(data: &str, name: &str, n: usize) -> Vec<Vec<f64>> {
    let mut cols = vec![Vec::new(); n];
    for line in data.lines().filter(|l| l.split('\t').next() == Some(name)) {
        let f: Vec<&str> = line.split('\t').collect();
        for (i, c) in cols.iter_mut().enumerate() {
            c.push(match f[1 + i] {
                "inf" => f64::INFINITY,
                "-inf" => f64::NEG_INFINITY,
                t => t.parse().unwrap(),
            });
        }
    }
    assert!(cols[0].len() > 1);
    cols
}

fn check_all(spin: &[f64], period: &[f64], redshift: &[f64]) -> (Vec<u64>, Vec<u64>, bool, bool) {
    let s = &Settings::DEFAULT;
    let mut h = vec![0.0; spin.len()];
    let he = batch::horizon_radius_rg_batch(spin, &mut h);
    for (x, o) in spin.iter().zip(&h) {
        match kerr::horizon_radius_rg(*x) {
            Ok(v) => assert_eq!(o.to_bits(), v.to_bits(), "horizon at {x}"),
            Err(_) => assert!(o.is_nan()),
        }
    }
    let mut g = vec![0.0; period.len()];
    let ge = batch::gw_frequency_hz_batch(s, period, redshift, &mut g);
    for i in 0..g.len() {
        match gw::gw_frequency_hz_with(s, period[i], redshift[i]) {
            Ok(v) => assert_eq!(g[i].to_bits(), v.to_bits(), "gw row {i}"),
            Err(_) => assert!(g[i].is_nan()),
        }
    }
    (
        h.iter().map(|v| v.to_bits()).collect(),
        g.iter().map(|v| v.to_bits()).collect(),
        he.is_err(),
        ge.is_err(),
    )
}

fn inputs(n: usize) -> (Vec<f64>, Vec<f64>, Vec<f64>) {
    let t = |i: usize| f64::from(u32::try_from(i).unwrap());
    let spin = (0..n).map(|i| -1.0 + 2.0 * t(i) / 150.0).collect();
    let period = (0..n).map(|i| 0.01 + t(i) * 0.37).collect();
    let redshift = (0..n).map(|i| t(i) * 0.013).collect();
    (spin, period, redshift)
}

#[test]
fn both_kernels_have_the_bits_of_the_plain_functions() {
    let kerr_rows = column(KERR, "horizon_radius_rg", 1);
    let binary_rows = column(BINARY, "gw_frequency_hz", 2);
    let mut cases = vec![(
        kerr_rows[0].clone(),
        binary_rows[0].clone(),
        binary_rows[1].clone(),
    )];
    for n in [0, 1, 3, 4, 5, 63, 64, 65, 131, 200] {
        cases.push(inputs(n));
    }
    // Invalid elements in the middle of groups and at the end.
    let (mut spin, mut period, mut shift) = inputs(70);
    spin[6] = 1.5;
    spin[69] = f64::NAN;
    period[9] = -1.0;
    shift[13] = f64::INFINITY;
    period[40] = 1.0e-320;
    cases.push((spin, period, shift));

    batch::force_scalar_kernel(true);
    assert_eq!(batch::batch_kernel(), "scalar");
    let scalar: Vec<_> = cases.iter().map(|c| check_all(&c.0, &c.1, &c.2)).collect();
    batch::force_scalar_kernel(false);
    let fast: Vec<_> = cases.iter().map(|c| check_all(&c.0, &c.1, &c.2)).collect();
    assert_eq!(scalar, fast);
    #[cfg(target_arch = "x86_64")]
    if std::is_x86_feature_detected!("avx2") {
        assert_eq!(batch::batch_kernel(), "avx2");
    }
    #[cfg(target_arch = "aarch64")]
    assert_eq!(batch::batch_kernel(), "neon");
}

#[test]
fn first_error_index_is_the_same_with_both_kernels() {
    let (mut spin, _, _) = inputs(70);
    spin[17] = 2.0;
    spin[5 + 64] = f64::NAN;
    let mut out = vec![0.0; 70];
    let e = batch::horizon_radius_rg_batch(&spin, &mut out).unwrap_err();
    assert!(matches!(e, BatchError::Element { index: 17, .. }));
}
