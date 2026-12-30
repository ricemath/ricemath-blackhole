//! Scalar kernels of the batch calls. A kernel runs the plain function for each element, in order, in
//! chunks of at most `CHUNK` elements. The plain function is the definition of each result.

use crate::Error;
use crate::batch::BatchError;

/// The most elements that one chunk holds.
pub(crate) const CHUNK: usize = 64;

/// The name of the kernel that the batch calls use.
pub(crate) const NAME: &str = "scalar";

/// Check that a slice has the length of the first slice.
pub(crate) fn check(
    argument: &'static str,
    expected: usize,
    found: usize,
) -> Result<(), BatchError> {
    if expected == found {
        Ok(())
    } else {
        Err(BatchError::Length {
            argument,
            expected,
            found,
        })
    }
}

/// Keep the first failing element; give it NaN.
fn put(slot: &mut f64, index: usize, value: Result<f64, Error>, first: &mut Option<BatchError>) {
    match value {
        Ok(v) => *slot = v,
        Err(error) => {
            *slot = f64::NAN;
            if first.is_none() {
                *first = Some(BatchError::Element { index, error });
            }
        }
    }
}

fn finish(first: Option<BatchError>) -> Result<(), BatchError> {
    first.map_or(Ok(()), Err)
}

/// The name of the kernel that runs now.
pub(crate) fn name() -> &'static str {
    #[cfg(feature = "simd")]
    if crate::simd::avx2_available() {
        return "avx2";
    }
    #[cfg(feature = "simd")]
    if crate::simd::neon_available() {
        return "neon";
    }
    NAME
}

/// Horizon radii of the first valid groups of a chunk with the SIMD kernel; returns the count.
#[cfg(all(feature = "simd", target_arch = "x86_64"))]
pub(crate) fn horizon_prefix(spin: &[f64], out: &mut [f64]) -> usize {
    crate::simd::x86_64::horizon(spin, out)
}

/// As above with the NEON kernel.
#[cfg(all(feature = "simd", target_arch = "aarch64"))]
pub(crate) fn horizon_prefix(spin: &[f64], out: &mut [f64]) -> usize {
    crate::simd::aarch64::horizon(spin, out)
}

/// No SIMD kernel: nothing is done.
#[cfg(not(all(feature = "simd", any(target_arch = "x86_64", target_arch = "aarch64"))))]
pub(crate) fn horizon_prefix(_spin: &[f64], _out: &mut [f64]) -> usize {
    0
}

/// Observed GW frequencies of the first valid groups of a chunk with the SIMD kernel; returns the count.
#[cfg(all(feature = "simd", target_arch = "x86_64"))]
pub(crate) fn gw_prefix(year: f64, p: &[f64], z: &[f64], out: &mut [f64]) -> usize {
    crate::simd::x86_64::gw_frequency(year, p, z, out)
}

/// As above with the NEON kernel.
#[cfg(all(feature = "simd", target_arch = "aarch64"))]
pub(crate) fn gw_prefix(year: f64, p: &[f64], z: &[f64], out: &mut [f64]) -> usize {
    crate::simd::aarch64::gw_frequency(year, p, z, out)
}

/// No SIMD kernel: nothing is done.
#[cfg(not(all(feature = "simd", any(target_arch = "x86_64", target_arch = "aarch64"))))]
pub(crate) fn gw_prefix(_year: f64, _p: &[f64], _z: &[f64], _out: &mut [f64]) -> usize {
    0
}

/// Kernel for one input. Lengths are already checked. `prefix` fills the start of a chunk and returns
/// the element count; the scalar function does the rest.
pub(crate) fn run1p(
    a: &[f64],
    out: &mut [f64],
    prefix: impl Fn(&[f64], &mut [f64]) -> usize,
    f: impl Fn(f64) -> Result<f64, Error>,
) -> Result<(), BatchError> {
    let mut first = None;
    for (c, (xs, os)) in a.chunks(CHUNK).zip(out.chunks_mut(CHUNK)).enumerate() {
        let done = prefix(xs, os);
        for (i, (x, o)) in xs.iter().zip(os.iter_mut()).enumerate().skip(done) {
            put(o, c * CHUNK + i, f(*x), &mut first);
        }
    }
    finish(first)
}

/// Scalar kernel for one input. Lengths are already checked.
pub(crate) fn run1(
    a: &[f64],
    out: &mut [f64],
    f: impl Fn(f64) -> Result<f64, Error>,
) -> Result<(), BatchError> {
    run1p(a, out, |_, _| 0, f)
}

/// Kernel for two inputs; see [`run1p`].
pub(crate) fn run2p(
    a: &[f64],
    b: &[f64],
    out: &mut [f64],
    prefix: impl Fn(&[f64], &[f64], &mut [f64]) -> usize,
    f: impl Fn(f64, f64) -> Result<f64, Error>,
) -> Result<(), BatchError> {
    let mut first = None;
    for (c, ((xs, ys), os)) in a
        .chunks(CHUNK)
        .zip(b.chunks(CHUNK))
        .zip(out.chunks_mut(CHUNK))
        .enumerate()
    {
        let done = prefix(xs, ys, os);
        for (i, ((x, y), o)) in xs.iter().zip(ys).zip(os.iter_mut()).enumerate().skip(done) {
            put(o, c * CHUNK + i, f(*x, *y), &mut first);
        }
    }
    finish(first)
}

/// Scalar kernel for three inputs. Lengths are already checked.
pub(crate) fn run3(
    a: &[f64],
    b: &[f64],
    c3: &[f64],
    out: &mut [f64],
    f: impl Fn(f64, f64, f64) -> Result<f64, Error>,
) -> Result<(), BatchError> {
    let mut first = None;
    for (c, (((xs, ys), zs), os)) in a
        .chunks(CHUNK)
        .zip(b.chunks(CHUNK))
        .zip(c3.chunks(CHUNK))
        .zip(out.chunks_mut(CHUNK))
        .enumerate()
    {
        for (i, (((x, y), z), o)) in xs.iter().zip(ys).zip(zs).zip(os.iter_mut()).enumerate() {
            put(o, c * CHUNK + i, f(*x, *y, *z), &mut first);
        }
    }
    finish(first)
}
