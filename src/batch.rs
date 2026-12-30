//! Batch calls: one slice for each input, results in a slice of the caller.
//!
//! Each element of the result has the same bits as the plain function for that element. A batch call
//! checks all lengths first and writes nothing when one is wrong. An element with an invalid input gets
//! NaN; the call goes on with the other elements and then returns the first such index with the error
//! of the plain function. The calls do not allocate memory; they work in chunks of at most 64 elements.
//!
//! ```
//! use ricemath_blackhole::batch::horizon_radius_rg_batch;
//! let spin = [0.0, 0.5, 2.0];
//! let mut out = [0.0; 3];
//! let e = horizon_radius_rg_batch(&spin, &mut out).unwrap_err();
//! assert_eq!(out[0], 2.0);
//! assert!(out[2].is_nan());
//! assert!(e.to_string().contains("element 2"));
//! ```

mod kernel;

use crate::{Error, Settings, gw, kerr};
use core::fmt;

/// The error of a batch call.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum BatchError {
    /// A slice has a length that differs from the length of the first input slice. Nothing was written.
    Length {
        /// The name of the slice.
        argument: &'static str,
        /// The length of the first input slice.
        expected: usize,
        /// The length of the slice.
        found: usize,
    },
    /// The first element with an invalid input. Its result and each other such result is NaN.
    Element {
        /// The index of the element.
        index: usize,
        /// The error of the plain function for this element.
        error: Error,
    },
}

impl fmt::Display for BatchError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            BatchError::Length {
                argument,
                expected,
                found,
            } => write!(
                f,
                "slice `{argument}` has length {found}, expected {expected}"
            ),
            BatchError::Element { index, error } => write!(f, "element {index}: {error}"),
        }
    }
}

#[cfg(feature = "std")]
impl core::error::Error for BatchError {}

/// The name of the kernel that the batch calls use: `"scalar"`, `"avx2"` or `"neon"` with the feature
/// `simd` on a processor with AVX2 or on ARM64.
///
/// ```
/// let name = ricemath_blackhole::batch::batch_kernel();
/// assert!(name == "scalar" || name == "avx2" || name == "neon");
/// ```
///
/// # References
///
/// Method: `docs/methods/batch.md#batch_kernel`.
/// Kind: definition; the method section gives the source or the derivation.
#[must_use]
pub fn batch_kernel() -> &'static str {
    kernel::name()
}

/// Force the scalar kernel (`true`) or release it (`false`). A hook for tests: both kernels give the
/// same bits.
///
/// # References
///
/// Method: `docs/methods/batch.md#force_scalar_kernel`.
/// Kind: definition; the method section gives the source or the derivation.
#[cfg(feature = "simd")]
pub fn force_scalar_kernel(on: bool) {
    crate::simd::force_scalar(on);
}

/// [`kerr::horizon_radius_rg`] for each element of `spin`.
///
/// # Errors
/// `BatchError::Length` when `out` and `spin` differ in length (nothing is written);
/// `BatchError::Element` with the first invalid element and the error of the plain function.
///
/// ```
/// let mut out = [0.0; 2];
/// ricemath_blackhole::batch::horizon_radius_rg_batch(&[0.0, 1.0], &mut out).unwrap();
/// assert_eq!(out, [2.0, 1.0]);
/// ```
///
/// # References
///
/// Same as `horizon_radius_rg` in value, units, range and errors; see its method and sources.
pub fn horizon_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError> {
    kernel::check("out", spin.len(), out.len())?;
    kernel::run1p(spin, out, kernel::horizon_prefix, kerr::horizon_radius_rg)
}

/// [`kerr::isco_radius_rg`] for each element of `spin`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`].
///
/// ```
/// let mut out = [0.0; 1];
/// ricemath_blackhole::batch::isco_radius_rg_batch(&[0.0], &mut out).unwrap();
/// assert_eq!(out[0], 6.0);
/// ```
///
/// # References
///
/// Same as `isco_radius_rg` in value, units, range and errors; see its method and sources.
pub fn isco_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError> {
    kernel::check("out", spin.len(), out.len())?;
    kernel::run1(spin, out, kerr::isco_radius_rg)
}

/// [`kerr::photon_orbit_radius_rg`] for each element of `spin`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`].
///
/// ```
/// let mut out = [0.0; 1];
/// ricemath_blackhole::batch::photon_orbit_radius_rg_batch(&[0.0], &mut out).unwrap();
/// assert!((out[0] - 3.0).abs() < 1e-12);
/// ```
///
/// # References
///
/// Same as `photon_orbit_radius_rg` in value, units, range and errors; see its method and sources.
pub fn photon_orbit_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError> {
    kernel::check("out", spin.len(), out.len())?;
    kernel::run1(spin, out, kerr::photon_orbit_radius_rg)
}

/// [`kerr::isco_efficiency`] for each element of `spin`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`].
///
/// ```
/// let mut out = [0.0; 1];
/// ricemath_blackhole::batch::isco_efficiency_batch(&[0.0], &mut out).unwrap();
/// assert!((out[0] - 0.0572).abs() < 1e-3);
/// ```
///
/// # References
///
/// Same as `isco_efficiency` in value, units, range and errors; see its method and sources.
pub fn isco_efficiency_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError> {
    kernel::check("out", spin.len(), out.len())?;
    kernel::run1(spin, out, kerr::isco_efficiency)
}

/// [`kerr::orbital_frequency_hz_with`] for each row of `mass_msun`, `spin` and `radius_rg`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`]; a wrong length names `spin`, `radius_rg` or `out`.
///
/// ```
/// use ricemath_blackhole::{Settings, batch::orbital_frequency_hz_batch};
/// let mut out = [0.0; 1];
/// orbital_frequency_hz_batch(&Settings::DEFAULT, &[10.0], &[0.0], &[6.0], &mut out).unwrap();
/// assert!((out[0] / 220.0 - 1.0).abs() < 0.01);
/// ```
///
/// # References
///
/// Same as `orbital_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn orbital_frequency_hz_batch(
    settings: &Settings,
    mass_msun: &[f64],
    spin: &[f64],
    radius_rg: &[f64],
    out: &mut [f64],
) -> Result<(), BatchError> {
    let n = mass_msun.len();
    kernel::check("spin", n, spin.len())?;
    kernel::check("radius_rg", n, radius_rg.len())?;
    kernel::check("out", n, out.len())?;
    kernel::run3(mass_msun, spin, radius_rg, out, |m, a, r| {
        kerr::orbital_frequency_hz_with(settings, m, a, r)
    })
}

/// [`gw::gw_frequency_hz_with`] for each row of `orbital_period_yr` and `redshift`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`]; a wrong length names `redshift` or `out`.
///
/// ```
/// use ricemath_blackhole::{Settings, batch::gw_frequency_hz_batch};
/// let mut out = [0.0; 1];
/// gw_frequency_hz_batch(&Settings::DEFAULT, &[1.0], &[0.0], &mut out).unwrap();
/// assert!(out[0] > 0.0);
/// ```
///
/// # References
///
/// Same as `gw_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn gw_frequency_hz_batch(
    settings: &Settings,
    orbital_period_yr: &[f64],
    redshift: &[f64],
    out: &mut [f64],
) -> Result<(), BatchError> {
    let n = orbital_period_yr.len();
    kernel::check("redshift", n, redshift.len())?;
    kernel::check("out", n, out.len())?;
    let year = settings.constants.julian_year.value();
    kernel::run2p(
        orbital_period_yr,
        redshift,
        out,
        |p, z, o| kernel::gw_prefix(year, p, z, o),
        |p, z| gw::gw_frequency_hz_with(settings, p, z),
    )
}

/// [`gw::strain_amplitude_face_on_with`] for each row of `chirp_mass_msun`, `gw_frequency_hz` and
/// `distance_mpc`.
///
/// # Errors
/// As [`horizon_radius_rg_batch`]; a wrong length names `gw_frequency_hz`, `distance_mpc` or `out`.
///
/// ```
/// use ricemath_blackhole::{Settings, batch::strain_amplitude_face_on_batch};
/// let mut out = [0.0; 1];
/// strain_amplitude_face_on_batch(&Settings::DEFAULT, &[1.0e9], &[1.0e-8], &[100.0], &mut out).unwrap();
/// assert!(out[0] > 0.0 && out[0] < 1.0e-10);
/// ```
///
/// # References
///
/// Same as `strain_amplitude_face_on` in value, units, range and errors; see its method and sources.
pub fn strain_amplitude_face_on_batch(
    settings: &Settings,
    chirp_mass_msun: &[f64],
    gw_frequency_hz: &[f64],
    distance_mpc: &[f64],
    out: &mut [f64],
) -> Result<(), BatchError> {
    let n = chirp_mass_msun.len();
    kernel::check("gw_frequency_hz", n, gw_frequency_hz.len())?;
    kernel::check("distance_mpc", n, distance_mpc.len())?;
    kernel::check("out", n, out.len())?;
    kernel::run3(
        chirp_mass_msun,
        gw_frequency_hz,
        distance_mpc,
        out,
        |m, f, d| gw::strain_amplitude_face_on_with(settings, m, f, d),
    )
}
