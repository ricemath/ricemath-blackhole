//! Timing of the batch calls: a loop over the plain function, the batch call with the scalar kernel and,
//! where one exists, the batch call with the SIMD kernel. No dependency: only `std::time`.
//!
//! Run: `cargo bench --offline --locked --features simd --bench batch`
//! The output is the rows of the table in docs/benchmarks.md (nanoseconds per element, best of 5).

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
#![expect(
    clippy::too_many_lines,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::unwrap_used,
    reason = "test and example code: the lint is normal here"
)]

use std::hint::black_box;
use std::time::Instant;

use ricemath_blackhole::{Settings, batch, gw, kerr};

const SIZES: [usize; 3] = [64, 1_000, 100_000];
const ROUNDS: usize = 5;

/// Best time of `ROUNDS` rounds, in nanoseconds per element.
fn time_ns(n: usize, mut run: impl FnMut()) -> f64 {
    let reps = (400_000 / n).max(1);
    let mut best = f64::INFINITY;
    for _ in 0..ROUNDS {
        let start = Instant::now();
        for _ in 0..reps {
            run();
        }
        let per =
            start.elapsed().as_secs_f64() * 1.0e9 / f64::from(u32::try_from(reps * n).unwrap());
        best = best.min(per);
    }
    best
}

fn ramp(n: usize, low: f64, high: f64) -> Vec<f64> {
    let count = u32::try_from(n).unwrap();
    let len = f64::from(count);
    (0..count)
        .map(|i| low + (high - low) * f64::from(i) / len)
        .collect()
}

/// Print one row. `simd` is `None` when the call has no SIMD kernel.
fn row(name: &str, n: usize, plain: f64, scalar: f64, simd: Option<f64>) {
    let simd = simd.map_or_else(|| "none".to_string(), |v| format!("{v:.2}"));
    println!("| `{name}` | {n} | {plain:.2} | {scalar:.2} | {simd} |");
}

/// Time a call with the scalar kernel and, with the feature `simd`, with the SIMD kernel.
fn kernels(has_simd: bool, n: usize, mut batch_call: impl FnMut()) -> (f64, Option<f64>) {
    #[cfg(feature = "simd")]
    {
        batch::force_scalar_kernel(true);
        let scalar = time_ns(n, &mut batch_call);
        batch::force_scalar_kernel(false);
        let simd =
            (has_simd && batch::batch_kernel() != "scalar").then(|| time_ns(n, &mut batch_call));
        (scalar, simd)
    }
    #[cfg(not(feature = "simd"))]
    {
        let _ = has_simd;
        (time_ns(n, &mut batch_call), None)
    }
}

fn main() {
    let s = Settings::DEFAULT;
    println!("kernel: {}", batch::batch_kernel());
    println!(
        "| Call | Elements | Plain loop (ns/element) | Scalar batch (ns/element) | SIMD batch (ns/element) |"
    );
    println!("|---|---|---|---|---|");
    for n in SIZES {
        let spin = ramp(n, 0.0, 0.99);
        let mass = ramp(n, 1.0, 100.0);
        let radius = ramp(n, 6.0, 20.0);
        let period = ramp(n, 0.01, 1.0);
        let redshift = ramp(n, 0.0, 2.0);
        let chirp = ramp(n, 1.0e8, 1.0e9);
        let freq = ramp(n, 1.0e-9, 1.0e-7);
        let dist = ramp(n, 10.0, 1000.0);
        let mut out = vec![0.0; n];

        let plain = time_ns(n, || {
            for (o, &a) in out.iter_mut().zip(&spin) {
                *o = black_box(kerr::horizon_radius_rg(black_box(a)).unwrap());
            }
        });
        let (sc, si) = kernels(true, n, || {
            batch::horizon_radius_rg_batch(black_box(&spin), &mut out).unwrap();
        });
        row("horizon_radius_rg", n, plain, sc, si);

        let plain = time_ns(n, || {
            for (o, &a) in out.iter_mut().zip(&spin) {
                *o = black_box(kerr::isco_radius_rg(black_box(a)).unwrap());
            }
        });
        let (sc, si) = kernels(false, n, || {
            batch::isco_radius_rg_batch(black_box(&spin), &mut out).unwrap();
        });
        row("isco_radius_rg", n, plain, sc, si);

        let plain = time_ns(n, || {
            for (o, &a) in out.iter_mut().zip(&spin) {
                *o = black_box(kerr::photon_orbit_radius_rg(black_box(a)).unwrap());
            }
        });
        let (sc, si) = kernels(false, n, || {
            batch::photon_orbit_radius_rg_batch(black_box(&spin), &mut out).unwrap();
        });
        row("photon_orbit_radius_rg", n, plain, sc, si);

        let plain = time_ns(n, || {
            for (o, &a) in out.iter_mut().zip(&spin) {
                *o = black_box(kerr::isco_efficiency(black_box(a)).unwrap());
            }
        });
        let (sc, si) = kernels(false, n, || {
            batch::isco_efficiency_batch(black_box(&spin), &mut out).unwrap();
        });
        row("isco_efficiency", n, plain, sc, si);

        let plain = time_ns(n, || {
            for i in 0..n {
                out[i] = black_box(
                    kerr::orbital_frequency_hz_with(&s, black_box(mass[i]), spin[i], radius[i])
                        .unwrap(),
                );
            }
        });
        let (sc, si) = kernels(false, n, || {
            batch::orbital_frequency_hz_batch(&s, black_box(&mass), &spin, &radius, &mut out)
                .unwrap();
        });
        row("orbital_frequency_hz", n, plain, sc, si);

        let plain = time_ns(n, || {
            for i in 0..n {
                out[i] = black_box(
                    gw::gw_frequency_hz_with(&s, black_box(period[i]), redshift[i]).unwrap(),
                );
            }
        });
        let (sc, si) = kernels(true, n, || {
            batch::gw_frequency_hz_batch(&s, black_box(&period), &redshift, &mut out).unwrap();
        });
        row("gw_frequency_hz", n, plain, sc, si);

        let plain = time_ns(n, || {
            for i in 0..n {
                out[i] = black_box(
                    gw::strain_amplitude_face_on_with(&s, black_box(chirp[i]), freq[i], dist[i])
                        .unwrap(),
                );
            }
        });
        let (sc, si) = kernels(false, n, || {
            batch::strain_amplitude_face_on_batch(&s, black_box(&chirp), &freq, &dist, &mut out)
                .unwrap();
        });
        row("strain_amplitude_face_on", n, plain, sc, si);
    }
}
