//! NEON kernels: 2 elements of `f64` for each step. Each lane does the operations of the scalar code in
//! the same order. Separate multiply and add intrinsics; no fused multiply-add. Inputs are checked in
//! safe code; a group with an invalid input or a result that is not finite is left to the scalar kernel,
//! which reports the error. NEON is always present on ARM64, so no run-time check is needed.

use core::arch::aarch64::{
    vaddq_f64, vdivq_f64, vdupq_n_f64, vld1q_f64, vmulq_f64, vsqrtq_f64, vst1q_f64, vsubq_f64,
};

/// `1 + sqrt((1 - a) * (1 + a))` for 2 spins.
fn horizon2(a: &[f64; 2]) -> [f64; 2] {
    let mut out = [0.0; 2];
    // SAFETY: NEON is available on every ARM64 target.
    let one = unsafe { vdupq_n_f64(1.0) };
    // SAFETY: a points to two f64 values and NEON is available.
    let x = unsafe { vld1q_f64(a.as_ptr()) };
    // SAFETY: NEON is available on every ARM64 target.
    let difference = unsafe { vsubq_f64(one, x) };
    // SAFETY: NEON is available on every ARM64 target.
    let sum = unsafe { vaddq_f64(one, x) };
    // SAFETY: NEON is available on every ARM64 target.
    let product = unsafe { vmulq_f64(difference, sum) };
    // SAFETY: NEON is available on every ARM64 target.
    let root = unsafe { vsqrtq_f64(product) };
    // SAFETY: NEON is available on every ARM64 target.
    let result = unsafe { vaddq_f64(one, root) };
    // SAFETY: out has space for two f64 values and NEON is available.
    unsafe { vst1q_f64(out.as_mut_ptr(), result) };
    out
}

/// `2 / (p * year * (1 + z))` for 2 periods and redshifts.
fn gw2(year: f64, p: &[f64; 2], z: &[f64; 2]) -> [f64; 2] {
    let mut out = [0.0; 2];
    // SAFETY: NEON is available on every ARM64 target.
    let one = unsafe { vdupq_n_f64(1.0) };
    // SAFETY: p points to two f64 values and NEON is available.
    let periods = unsafe { vld1q_f64(p.as_ptr()) };
    // SAFETY: z points to two f64 values and NEON is available.
    let redshifts = unsafe { vld1q_f64(z.as_ptr()) };
    // SAFETY: NEON is available on every ARM64 target.
    let years = unsafe { vdupq_n_f64(year) };
    // SAFETY: NEON is available on every ARM64 target.
    let duration = unsafe { vmulq_f64(periods, years) };
    // SAFETY: NEON is available on every ARM64 target.
    let shifted = unsafe { vaddq_f64(one, redshifts) };
    // SAFETY: NEON is available on every ARM64 target.
    let denominator = unsafe { vmulq_f64(duration, shifted) };
    // SAFETY: NEON is available on every ARM64 target.
    let two = unsafe { vdupq_n_f64(2.0) };
    // SAFETY: NEON is available on every ARM64 target.
    let result = unsafe { vdivq_f64(two, denominator) };
    // SAFETY: out has space for two f64 values and NEON is available.
    unsafe { vst1q_f64(out.as_mut_ptr(), result) };
    out
}

fn group(s: &[f64]) -> [f64; 2] {
    let mut out = [0.0; 2];
    for (target, source) in out.iter_mut().zip(s) {
        *target = *source;
    }
    out
}

/// Fill the start of `out` for the valid groups of 2 spins. Returns the number of elements written; the
/// scalar kernel does the rest.
pub(crate) fn horizon(spin: &[f64], out: &mut [f64]) -> usize {
    if !super::neon_available() {
        return 0;
    }
    let mut done = 0;
    for (xs, os) in spin.chunks_exact(2).zip(out.chunks_exact_mut(2)) {
        let a = group(xs);
        if !a.iter().all(|v| v.is_finite() && (-1.0..=1.0).contains(v)) {
            break;
        }
        os.copy_from_slice(&horizon2(&a));
        done += 2;
    }
    done
}

/// Fill the start of `out` for the valid groups of 2 rows. Returns the number of elements written.
pub(crate) fn gw_frequency(year: f64, period: &[f64], redshift: &[f64], out: &mut [f64]) -> usize {
    if !super::neon_available() {
        return 0;
    }
    let mut done = 0;
    for ((ps, zs), os) in period
        .chunks_exact(2)
        .zip(redshift.chunks_exact(2))
        .zip(out.chunks_exact_mut(2))
    {
        let (p, z) = (group(ps), group(zs));
        if !p.iter().all(|v| v.is_finite() && *v > 0.0)
            || !z.iter().all(|v| v.is_finite() && *v >= 0.0)
        {
            break;
        }
        let r = gw2(year, &p, &z);
        if !r.iter().all(|v| v.is_finite()) {
            break;
        }
        os.copy_from_slice(&r);
        done += 2;
    }
    done
}
