//! AVX2 kernels: 4 elements of `f64` for each step. Each lane does the operations of the scalar code in
//! the same order. No fused multiply-add. Inputs are checked in safe code; a group with an invalid input
//! or a result that is not finite is left to the scalar kernel, which reports the error.

use core::arch::x86_64::{
    __m256d, _mm256_add_pd, _mm256_div_pd, _mm256_loadu_pd, _mm256_mul_pd, _mm256_set1_pd,
    _mm256_sqrt_pd, _mm256_storeu_pd, _mm256_sub_pd,
};

/// `1 + sqrt((1 - a) * (1 + a))` for 4 spins.
///
/// # Safety
/// The processor must have AVX2.
#[target_feature(enable = "avx2")]
unsafe fn horizon4(a: &[f64; 4]) -> [f64; 4] {
    let mut out = [0.0; 4];
    let one: __m256d = _mm256_set1_pd(1.0);
    // SAFETY: a points to four f64 values; the caller guarantees AVX2.
    let x = unsafe { _mm256_loadu_pd(a.as_ptr()) };
    let product = _mm256_mul_pd(_mm256_sub_pd(one, x), _mm256_add_pd(one, x));
    let result = _mm256_add_pd(one, _mm256_sqrt_pd(product));
    // SAFETY: out has space for four f64 values; the caller guarantees AVX2.
    unsafe { _mm256_storeu_pd(out.as_mut_ptr(), result) };
    out
}

/// `2 / (p * year * (1 + z))` for 4 periods and redshifts.
///
/// # Safety
/// The processor must have AVX2.
#[target_feature(enable = "avx2")]
unsafe fn gw4(year: f64, p: &[f64; 4], z: &[f64; 4]) -> [f64; 4] {
    let mut out = [0.0; 4];
    let one = _mm256_set1_pd(1.0);
    // SAFETY: p points to four f64 values; the caller guarantees AVX2.
    let periods = unsafe { _mm256_loadu_pd(p.as_ptr()) };
    // SAFETY: z points to four f64 values; the caller guarantees AVX2.
    let redshifts = unsafe { _mm256_loadu_pd(z.as_ptr()) };
    let denominator = _mm256_mul_pd(
        _mm256_mul_pd(periods, _mm256_set1_pd(year)),
        _mm256_add_pd(one, redshifts),
    );
    let result = _mm256_div_pd(_mm256_set1_pd(2.0), denominator);
    // SAFETY: out has space for four f64 values; the caller guarantees AVX2.
    unsafe { _mm256_storeu_pd(out.as_mut_ptr(), result) };
    out
}

fn group(s: &[f64]) -> [f64; 4] {
    let mut out = [0.0; 4];
    for (target, source) in out.iter_mut().zip(s) {
        *target = *source;
    }
    out
}

/// Fill the start of `out` for the valid groups of 4 spins. Returns the number of elements written; the
/// scalar kernel does the rest.
pub(crate) fn horizon(spin: &[f64], out: &mut [f64]) -> usize {
    if !super::avx2_available() {
        return 0;
    }
    let mut done = 0;
    for (xs, os) in spin.chunks_exact(4).zip(out.chunks_exact_mut(4)) {
        let a = group(xs);
        if !a.iter().all(|v| v.is_finite() && (-1.0..=1.0).contains(v)) {
            break;
        }
        // SAFETY: `avx2_available` returned true above.
        os.copy_from_slice(&unsafe { horizon4(&a) });
        done += 4;
    }
    done
}

/// Fill the start of `out` for the valid groups of 4 rows. Returns the number of elements written.
pub(crate) fn gw_frequency(year: f64, period: &[f64], redshift: &[f64], out: &mut [f64]) -> usize {
    if !super::avx2_available() {
        return 0;
    }
    let mut done = 0;
    for ((ps, zs), os) in period
        .chunks_exact(4)
        .zip(redshift.chunks_exact(4))
        .zip(out.chunks_exact_mut(4))
    {
        let (p, z) = (group(ps), group(zs));
        if !p.iter().all(|v| v.is_finite() && *v > 0.0)
            || !z.iter().all(|v| v.is_finite() && *v >= 0.0)
        {
            break;
        }
        // SAFETY: `avx2_available` returned true above.
        let r = unsafe { gw4(year, &p, &z) };
        if !r.iter().all(|v| v.is_finite()) {
            break;
        }
        os.copy_from_slice(&r);
        done += 4;
    }
    done
}
