//! Kerr black holes: radii, circular equatorial orbits and orbital frequencies.
//!
//! All functions are exact formulas of the Kerr metric in Boyer-Lindquist coordinates for circular orbits in
//! the equatorial plane. `spin` is `a = c J / (G M^2)` from -1 to 1 (both ends included). A positive spin is a
//! prograde orbit and a negative spin is a retrograde orbit around a hole with the spin `|a|`. A name with
//! `_rg` is a radius in units of `G M / c^2`. `G M` is `constants.solar_mass_parameter` times the mass in solar
//! masses. Only the functions that return a length or a frequency in SI units use constants, so only they have
//! a `_with` form.
//!
//! Method: each equation is derived from the definition of the function (the effective potential of
//! equatorial geodesics of the Kerr metric). No fitted constant is used.

use crate::exact::ratio;
use crate::{
    Error, Measured, Propagated, Settings, Unavailable, Uncertain, UncertainError, Warning,
    WarningKind,
};
use libm::{acos, cbrt, cos, sin, sqrt};

fn spin_ok(spin: f64) -> Result<(), Error> {
    if spin.is_finite() && (-1.0..=1.0).contains(&spin) {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument: "spin" })
    }
}

fn mass_ok(mass_msun: f64) -> Result<(), Error> {
    if mass_msun.is_finite() && mass_msun > 0.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "mass_msun",
        })
    }
}

fn above_photon(spin: f64, radius_rg: f64) -> Result<(), Error> {
    spin_ok(spin)?;
    if radius_rg.is_finite() && radius_rg > photon_orbit_radius_rg(spin)? {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "radius_rg",
        })
    }
}

/// A result that overflowed or is NaN is an error that names the argument to check.
fn finite(value: f64, argument: &'static str) -> Result<f64, Error> {
    if value.is_finite() {
        Ok(value)
    } else {
        Err(Error::NotFinite { argument })
    }
}

fn gm_of(settings: &Settings, mass_msun: f64) -> f64 {
    settings.constants.solar_mass_parameter.value() * mass_msun
}

/// Variance of a result from the standard deviations of `G M_sun` and `c`; the result goes as
/// `(G M_sun)^gm_power c^c_power`.
pub(crate) fn settings_variance(
    settings: &Settings,
    value: f64,
    gm_power: f64,
    c_power: f64,
) -> f64 {
    let k = &settings.constants;
    let a = gm_power * k.solar_mass_parameter.std_dev() / k.solar_mass_parameter.value();
    let b = c_power * k.speed_of_light.std_dev() / k.speed_of_light.value();
    value * value * (a * a + b * b)
}

/// One input of a propagation: name, lower and upper limit of its range.
pub(crate) type Limit = (&'static str, f64, f64);

// exact-ok-begin: rounding tolerances of the correlation check, not physical numbers
fn check_correlation<const N: usize>(r: &[[f64; N]; N]) -> Result<(), UncertainError> {
    let bad = |reason| Err(UncertainError::BadCorrelation { reason });
    for (i, row) in r.iter().enumerate() {
        let Some(diagonal) = row.get(i) else {
            return bad("has a diagonal other than 1");
        };
        let delta = (*diagonal - 1.0).abs();
        if delta.is_nan() || delta > 1e-12 {
            return bad("has a diagonal other than 1");
        }
        for (other, entry) in r.iter().zip(row).take(i) {
            let Some(transposed) = other.get(i) else {
                return bad("is not symmetric");
            };
            let delta = (*entry - *transposed).abs();
            if delta.is_nan() || delta > 1e-12 {
                return bad("is not symmetric");
            }
        }
    }
    // Cholesky keeps the original subtraction order for each pivot and residual.
    let mut l = [[0.0_f64; N]; N];
    for (j, row) in r.iter().enumerate() {
        let Some(diagonal) = row.get(j) else {
            return bad("is not positive semidefinite");
        };
        let Some(pivot) = l.get(j) else {
            return bad("is not positive semidefinite");
        };
        let mut pivot = *pivot;
        let mut d = *diagonal;
        for entry in pivot.iter().take(j) {
            d -= entry * entry;
        }
        if d.is_nan() || d < -1e-9 {
            return bad("is not positive semidefinite");
        }
        if d > 1e-12 {
            let root = sqrt(d);
            let Some(entry) = pivot.get_mut(j) else {
                return bad("is not positive semidefinite");
            };
            *entry = root;
            let Some(target) = l.get_mut(j) else {
                return bad("is not positive semidefinite");
            };
            *target = pivot;
            for (input, target) in r.iter().zip(l.iter_mut()).skip(j + 1) {
                let Some(entry) = input.get(j) else {
                    return bad("is not positive semidefinite");
                };
                let mut residual = *entry;
                for (left, right) in target.iter().zip(pivot).take(j) {
                    residual -= left * right;
                }
                let Some(entry) = target.get_mut(j) else {
                    return bad("is not positive semidefinite");
                };
                *entry = residual / root;
            }
        } else {
            for (input, target) in r.iter().zip(l.iter()).skip(j + 1) {
                let Some(entry) = input.get(j) else {
                    return bad("is not positive semidefinite");
                };
                let mut residual = *entry;
                for (left, right) in target.iter().zip(pivot).take(j) {
                    residual -= left * right;
                }
                if residual.abs() > 1e-9 {
                    return bad("is not positive semidefinite");
                }
            }
        }
    }
    Ok(())
}

// exact-ok-end

/// Combines value, exact gradient, standard deviations, correlation and the variance of the settings.
/// An infinite derivative is an error when its input has a standard deviation above 0. For an exact
/// input the entry of the returned gradient is 0.
pub(crate) fn combine<const N: usize>(
    value: f64,
    gradient: [f64; N],
    values: &[f64; N],
    std_devs: &[f64; N],
    correlation: Option<&[[f64; N]; N]>,
    settings_var: f64,
    limits: [Limit; N],
) -> Result<Propagated<f64, N>, UncertainError> {
    for (sd, limit) in std_devs.iter().zip(&limits) {
        if !(sd.is_finite() && *sd >= 0.0) {
            return Err(UncertainError::BadStdDev { input: limit.0 });
        }
    }
    if let Some(r) = correlation {
        check_correlation(r)?;
    }
    let mut g = gradient;
    let mut gradient = gradient;
    for ((derivative, saved), sd) in g.iter_mut().zip(&mut gradient).zip(std_devs) {
        if !derivative.is_finite() {
            if *sd > 0.0 {
                return Err(UncertainError::Unavailable(Unavailable {
                    reason: "no finite derivative",
                }));
            }
            *derivative = 0.0;
            *saved = 0.0;
        }
    }
    let mut var = settings_var;
    for (i, (gi, si)) in g.iter().zip(std_devs).enumerate() {
        for (j, (gj, sj)) in g.iter().zip(std_devs).enumerate() {
            let r = match correlation {
                Some(matrix) => matrix
                    .get(i)
                    .and_then(|row| row.get(j))
                    .copied()
                    .unwrap_or(0.0),
                None if i == j => 1.0,
                None => 0.0,
            };
            if *si != 0.0 && *sj != 0.0 && r != 0.0 {
                var += gi * gj * si * sj * r;
            }
        }
    }
    let std_dev = if var.is_finite() {
        sqrt(var.max(0.0))
    } else {
        scaled_std_dev(&g, std_devs, correlation, settings_var)?
    };
    let mut warning = None;
    for ((value, sd), (name, lo, hi)) in values.iter().zip(std_devs).zip(limits) {
        let s2 = 2.0 * sd;
        if value - s2 < lo || value + s2 > hi {
            warning = Some(Warning {
                kind: WarningKind::NearLimit,
                input: name,
            });
            break;
        }
    }
    Ok(Propagated {
        output: Uncertain {
            value,
            std_dev,
            warning,
        },
        gradient,
    })
}

fn scaled_std_dev<const N: usize>(
    gradient: &[f64; N],
    std_devs: &[f64; N],
    correlation: Option<&[[f64; N]; N]>,
    settings_var: f64,
) -> Result<f64, UncertainError> {
    let mut scale: f64 = 0.0;
    for (gi, si) in gradient.iter().zip(std_devs) {
        if *si == 0.0 {
            continue;
        }
        let magnitude = gi.abs() * si.abs();
        if magnitude.is_infinite() {
            return Err(UncertainError::Unavailable(Unavailable {
                reason: "uncertainty overflow",
            }));
        }
        scale = scale.max(magnitude);
    }
    if scale == 0.0 {
        return Err(UncertainError::Unavailable(Unavailable {
            reason: "uncertainty overflow",
        }));
    }
    let mut scaled_var = settings_var / scale / scale;
    for (i, (gi, si)) in gradient.iter().zip(std_devs).enumerate() {
        for (j, (gj, sj)) in gradient.iter().zip(std_devs).enumerate() {
            let r = match correlation {
                Some(matrix) => matrix
                    .get(i)
                    .and_then(|row| row.get(j))
                    .copied()
                    .unwrap_or(0.0),
                None if i == j => 1.0,
                None => 0.0,
            };
            if *si != 0.0 && *sj != 0.0 && r != 0.0 {
                scaled_var += (gi * si / scale) * (gj * sj / scale) * r;
            }
        }
    }
    if !scaled_var.is_finite() {
        return Err(UncertainError::Unavailable(Unavailable {
            reason: "uncertainty overflow",
        }));
    }
    Ok(scale * sqrt(scaled_var.max(0.0)))
}


fn unc<const N: usize>(p: Propagated<f64, N>) -> Uncertain<f64> {
    p.output
}

// ---------------------------------------------------------------------------------------------------
// a. gravitational radius

/// The gravitational radius `G M / c^2` in metres, with the default settings.
///
/// Units: mass in solar masses; result in metres. Range: mass above 0.
/// Errors: `OutOfRange { argument: "mass_msun" }` when the mass is not finite or not above 0.
///
/// ```
/// let r = ricemath_blackhole::kerr::gravitational_radius(1.0).unwrap();
/// assert!((r / 1476.625 - 1.0).abs() < 1e-5);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#gravitational_radius`.
/// Kind: definition; the method section gives the source or the derivation.
pub fn gravitational_radius(mass_msun: f64) -> Result<f64, Error> {
    gravitational_radius_with(&Settings::DEFAULT, mass_msun)
}

/// [`gravitational_radius`] with the settings of the caller.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// assert!(kerr::gravitational_radius_with(&Settings::DEFAULT, 2.0).unwrap() > 2900.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Same as `gravitational_radius` in value, units, range and errors; see its method and sources.
pub fn gravitational_radius_with(settings: &Settings, mass_msun: f64) -> Result<f64, Error> {
    mass_ok(mass_msun)?;
    let c = settings.constants.speed_of_light.value();
    Ok(gm_of(settings, mass_msun) / (c * c))
}

/// [`gravitational_radius`] with a standard deviation (the mass, and the settings `solar_mass_parameter` and
/// `speed_of_light`).
///
/// ```
/// use ricemath_blackhole::{kerr, Measured, Settings};
/// let m = Measured::new(10.0, 1.0).unwrap();
/// let u = kerr::gravitational_radius_u(&Settings::DEFAULT, m).unwrap();
/// assert!(u.std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `gravitational_radius` in value, units, range and errors; see its method and sources.
pub fn gravitational_radius_u(
    settings: &Settings,
    mass_msun: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    gravitational_radius_propagate(settings, &[mass_msun.value()], &[mass_msun.std_dev()], None)
        .map(unc)
}

/// The low-level form of [`gravitational_radius`]: the gradient is `[d r / d mass_msun]`.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// let p = kerr::gravitational_radius_propagate(&Settings::DEFAULT, &[2.0], &[0.0], None).unwrap();
/// assert!((p.gradient[0] * 2.0 / p.output.value - 1.0).abs() < 1e-15);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `gravitational_radius` in value, units, range and errors; see its method and sources.
pub fn gravitational_radius_propagate(
    settings: &Settings,
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let v = gravitational_radius_with(settings, values[0])?;
    let var = settings_variance(settings, v, 1.0, -2.0);
    combine(
        v,
        [v / values[0]],
        values,
        std_devs,
        correlation,
        var,
        [("mass_msun", 0.0, f64::INFINITY)],
    )
}

// ---------------------------------------------------------------------------------------------------
// b. horizon

/// The outer horizon radius `1 + sqrt((1 - a)(1 + a))` in units of `G M / c^2`. The sign of the spin has no
/// effect.
///
/// Range: spin from -1 to 1. Errors: `OutOfRange { argument: "spin" }`.
///
/// ```
/// assert_eq!(ricemath_blackhole::kerr::horizon_radius_rg(0.0).unwrap(), 2.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#horizon_radius_rg`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn horizon_radius_rg(spin: f64) -> Result<f64, Error> {
    spin_ok(spin)?;
    Ok(1.0 + sqrt((1.0 - spin) * (1.0 + spin)))
}

/// [`horizon_radius_rg`] with a standard deviation. At spin 1 or -1 the derivative is infinite (see
/// `spec/uncertainty.md` section 3).
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// let u = kerr::horizon_radius_rg_u(Measured::new(0.5, 0.01).unwrap()).unwrap();
/// assert!(u.std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `horizon_radius_rg` in value, units, range and errors; see its method and sources.
pub fn horizon_radius_rg_u(spin: Measured<f64>) -> Result<Uncertain<f64>, UncertainError> {
    horizon_radius_rg_propagate(&[spin.value()], &[spin.std_dev()], None).map(unc)
}

/// The low-level form of [`horizon_radius_rg`]; the gradient is `[d r / d spin]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::horizon_radius_rg_propagate(&[0.0], &[0.0], None).unwrap();
/// assert_eq!(p.gradient[0], 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `horizon_radius_rg` in value, units, range and errors; see its method and sources.
pub fn horizon_radius_rg_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let a = values[0];
    let v = horizon_radius_rg(a)?;
    let d = -a / sqrt((1.0 - a) * (1.0 + a));
    combine(
        v,
        [d],
        values,
        std_devs,
        correlation,
        0.0,
        [("spin", -1.0, 1.0)],
    )
}

// ---------------------------------------------------------------------------------------------------
// c. ISCO

fn isco_raw(a: f64) -> f64 {
    let z1 = 1.0 + cbrt((1.0 - a) * (1.0 + a)) * (cbrt(1.0 + a) + cbrt(1.0 - a));
    let z2 = sqrt(3.0 * a * a + z1 * z1);
    let s = if a >= 0.0 { 1.0 } else { -1.0 };
    let mut r = 3.0 + z2 - s * sqrt((3.0 - z1) * (3.0 + z1 + 2.0 * z2));
    if a.abs() <= ratio(99, 100) {
        // One Newton step on F = r^2 - 6 r + 8 a sqrt(r) - 3 a^2 restores the digits that `3 - Z1` loses
        // near spin 0.
        let x = sqrt(r);
        let f = r * r - 6.0 * r + 8.0 * a * x - 3.0 * a * a;
        let df = 2.0 * r - 6.0 + 4.0 * a / x;
        if df != 0.0 {
            r -= f / df;
        }
    }
    r
}

/// The radius of the innermost stable circular orbit in units of `G M / c^2`.
///
/// Range: spin from -1 to 1. Errors: `OutOfRange { argument: "spin" }`. The result is 6 at spin 0, 1 at
/// spin 1 and 9 at spin -1.
///
/// ```
/// assert!((ricemath_blackhole::kerr::isco_radius_rg(0.0).unwrap() - 6.0).abs() < 1e-14);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#isco_radius_rg`.
/// - Abramowicz and Fragile 2013, Eq. (32) and the line after Eq. (34), p. 16 of the arXiv PDF; formula; read: direct.
pub fn isco_radius_rg(spin: f64) -> Result<f64, Error> {
    spin_ok(spin)?;
    Ok(isco_raw(spin))
}

fn d_isco(a: f64) -> f64 {
    if a.partial_cmp(&(1.0)) == Some(core::cmp::Ordering::Equal) {
        return f64::NEG_INFINITY;
    }
    let r = isco_raw(a);
    let x = sqrt(r);
    -(8.0 * x - 6.0 * a) / (2.0 * r - 6.0 + 4.0 * a / x)
}

/// [`isco_radius_rg`] with a standard deviation. The derivative is infinite at spin 1.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// let u = kerr::isco_radius_rg_u(Measured::new(0.5, 0.01).unwrap()).unwrap();
/// assert!(u.std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `isco_radius_rg` in value, units, range and errors; see its method and sources.
pub fn isco_radius_rg_u(spin: Measured<f64>) -> Result<Uncertain<f64>, UncertainError> {
    isco_radius_rg_propagate(&[spin.value()], &[spin.std_dev()], None).map(unc)
}

/// The low-level form of [`isco_radius_rg`]; the gradient is `[d r / d spin]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::isco_radius_rg_propagate(&[0.0], &[0.0], None).unwrap();
/// assert!(p.gradient[0] < 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `isco_radius_rg` in value, units, range and errors; see its method and sources.
pub fn isco_radius_rg_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let v = isco_radius_rg(values[0])?;
    combine(
        v,
        [d_isco(values[0])],
        values,
        std_devs,
        correlation,
        0.0,
        [("spin", -1.0, 1.0)],
    )
}

// ---------------------------------------------------------------------------------------------------
// d. photon orbit

/// The radius of the circular photon orbit, `2 (1 + cos((2/3) arccos(-a)))`, in units of `G M / c^2`.
///
/// Range: spin from -1 to 1. Errors: `OutOfRange { argument: "spin" }`. The result is 3 at spin 0, 1 at
/// spin 1 and 4 at spin -1.
///
/// ```
/// assert!((ricemath_blackhole::kerr::photon_orbit_radius_rg(0.0).unwrap() - 3.0).abs() < 1e-14);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#photon_orbit_radius_rg`.
/// - Abramowicz and Fragile 2013, Eq. (30), p. 16 of the arXiv PDF; formula; read: direct.
pub fn photon_orbit_radius_rg(spin: f64) -> Result<f64, Error> {
    spin_ok(spin)?;
    if spin.to_bits() == 1.0_f64.to_bits() {
        return Ok(1.0);
    }
    Ok(2.0 * (1.0 + cos(ratio(2, 3) * acos(-spin))))
}

fn d_photon(a: f64) -> f64 {
    if a.partial_cmp(&(1.0)) == Some(core::cmp::Ordering::Equal) {
        return f64::NEG_INFINITY;
    }
    if a.partial_cmp(&(-1.0)) == Some(core::cmp::Ordering::Equal) {
        return ratio(-8, 9);
    }
    -ratio(4, 3) * sin(ratio(2, 3) * acos(-a)) / sqrt((1.0 - a) * (1.0 + a))
}

/// [`photon_orbit_radius_rg`] with a standard deviation. The derivative is infinite at spin 1.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// let u = kerr::photon_orbit_radius_rg_u(Measured::new(0.5, 0.01).unwrap()).unwrap();
/// assert!(u.std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `photon_orbit_radius_rg` in value, units, range and errors; see its method and sources.
pub fn photon_orbit_radius_rg_u(spin: Measured<f64>) -> Result<Uncertain<f64>, UncertainError> {
    photon_orbit_radius_rg_propagate(&[spin.value()], &[spin.std_dev()], None).map(unc)
}

/// The low-level form of [`photon_orbit_radius_rg`]; the gradient is `[d r / d spin]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::photon_orbit_radius_rg_propagate(&[-1.0], &[0.0], None).unwrap();
/// assert!((p.gradient[0] + 8.0 / 9.0).abs() < 1e-15);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `photon_orbit_radius_rg` in value, units, range and errors; see its method and sources.
pub fn photon_orbit_radius_rg_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let v = photon_orbit_radius_rg(values[0])?;
    combine(
        v,
        [d_photon(values[0])],
        values,
        std_devs,
        correlation,
        0.0,
        [("spin", -1.0, 1.0)],
    )
}

// ---------------------------------------------------------------------------------------------------
// e. specific energy

fn energy_raw(a: f64, r: f64) -> f64 {
    let x = sqrt(r);
    let n = r * x - 2.0 * x + a;
    let d = r * x - 3.0 * x + 2.0 * a;
    n / (r * sqrt(sqrt(r)) / x * sqrt(d))
}

/// The energy for each unit of rest-mass energy of a circular orbit,
/// `(r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2 a))`.
///
/// Range: spin from -1 to 1; the radius is above the photon orbit. A value above 1 is an unbound orbit and
/// is not an error. Errors: `OutOfRange` naming `spin` or `radius_rg`.
///
/// ```
/// let e = ricemath_blackhole::kerr::orbit_specific_energy(0.0, 4.0).unwrap();
/// assert!((e - 1.0).abs() < 1e-14);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#orbit_specific_energy`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn orbit_specific_energy(spin: f64, radius_rg: f64) -> Result<f64, Error> {
    above_photon(spin, radius_rg)?;
    finite(energy_raw(spin, radius_rg), "radius_rg")
}

fn d_energy(a: f64, r: f64) -> [f64; 2] {
    let x = sqrt(r);
    let n = r * x - 2.0 * x + a;
    let d = r * x - 3.0 * x + 2.0 * a;
    let p = r * sqrt(sqrt(r)) / x; // r^(3/4)
    let sd = sqrt(d);
    let da = (d - n) / (p * d * sd);
    let dn = 1.5 * x - 1.0 / x;
    let dd = 1.5 * x - 1.5 / x;
    let dr = dn / (p * sd) - 0.75 * n / (p * r * sd) - 0.5 * n * dd / (p * d * sd);
    [da, dr]
}

/// [`orbit_specific_energy`] with standard deviations, in the order spin, radius.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// let s = Measured::new(0.5, 0.01).unwrap();
/// let r = Measured::new(10.0, 0.1).unwrap();
/// assert!(kerr::orbit_specific_energy_u(s, r).unwrap().std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `orbit_specific_energy` in value, units, range and errors; see its method and sources.
pub fn orbit_specific_energy_u(
    spin: Measured<f64>,
    radius_rg: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    orbit_specific_energy_propagate(
        &[spin.value(), radius_rg.value()],
        &[spin.std_dev(), radius_rg.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of [`orbit_specific_energy`]; the gradient is `[d/d spin, d/d radius_rg]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::orbit_specific_energy_propagate(&[0.0, 10.0], &[0.0; 2], None).unwrap();
/// assert!(p.gradient[1] > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `orbit_specific_energy` in value, units, range and errors; see its method and sources.
pub fn orbit_specific_energy_propagate(
    values: &[f64; 2],
    std_devs: &[f64; 2],
    correlation: Option<&[[f64; 2]; 2]>,
) -> Result<Propagated<f64, 2>, UncertainError> {
    let v = orbit_specific_energy(values[0], values[1])?;
    let lo = photon_orbit_radius_rg(values[0])?;
    combine(
        v,
        d_energy(values[0], values[1]),
        values,
        std_devs,
        correlation,
        0.0,
        [("spin", -1.0, 1.0), ("radius_rg", lo, f64::INFINITY)],
    )
}

// ---------------------------------------------------------------------------------------------------
// f. ISCO efficiency

fn efficiency_raw(a: f64) -> f64 {
    let q = ratio(2, 3) / isco_raw(a);
    q / (1.0 + sqrt(1.0 - q))
}

/// The radiative efficiency `1 - E` of a thin disc that ends at the innermost stable orbit, with
/// `E = sqrt(1 - 2/(3 r))` and `r` from [`isco_radius_rg`]. It is computed as `q / (1 + sqrt(1 - q))`,
/// `q = 2/(3 r)`, without loss of digits. It does not include photons that the hole captures.
///
/// Range: spin from -1 to 1. Errors: `OutOfRange { argument: "spin" }`.
///
/// ```
/// let e = ricemath_blackhole::kerr::isco_efficiency(0.0).unwrap();
/// assert!((e - (1.0 - (8.0_f64 / 9.0).sqrt())).abs() < 1e-15);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#isco_efficiency`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn isco_efficiency(spin: f64) -> Result<f64, Error> {
    spin_ok(spin)?;
    Ok(efficiency_raw(spin))
}

fn d_efficiency(a: f64) -> f64 {
    if a.partial_cmp(&(1.0)) == Some(core::cmp::Ordering::Equal) {
        return f64::INFINITY;
    }
    let r = isco_raw(a);
    let q = ratio(2, 3) / r;
    (0.5 / sqrt(1.0 - q)) * (-q / r) * d_isco(a)
}

/// [`isco_efficiency`] with a standard deviation. The derivative is infinite at spin 1.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// assert!(kerr::isco_efficiency_u(Measured::new(0.5, 0.01).unwrap()).unwrap().std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `isco_efficiency` in value, units, range and errors; see its method and sources.
pub fn isco_efficiency_u(spin: Measured<f64>) -> Result<Uncertain<f64>, UncertainError> {
    isco_efficiency_propagate(&[spin.value()], &[spin.std_dev()], None).map(unc)
}

/// The low-level form of [`isco_efficiency`]; the gradient is `[d eta / d spin]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::isco_efficiency_propagate(&[0.0], &[0.0], None).unwrap();
/// assert!(p.gradient[0] > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `isco_efficiency` in value, units, range and errors; see its method and sources.
pub fn isco_efficiency_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let v = isco_efficiency(values[0])?;
    combine(
        v,
        [d_efficiency(values[0])],
        values,
        std_devs,
        correlation,
        0.0,
        [("spin", -1.0, 1.0)],
    )
}

// ---------------------------------------------------------------------------------------------------
// g, h, i. frequencies

fn orbital_raw(s: &Settings, m: f64, a: f64, r: f64) -> f64 {
    let c = s.constants.speed_of_light.value();
    c * c * c / (2.0 * core::f64::consts::PI * gm_of(s, m)) / (r * sqrt(r) + a)
}

fn radial_q(a: f64, r: f64) -> f64 {
    1.0 - 6.0 / r + 8.0 * a / (r * sqrt(r)) - 3.0 * a * a / (r * r)
}

fn vertical_q(a: f64, r: f64) -> f64 {
    1.0 - 4.0 * a / (r * sqrt(r)) + 3.0 * a * a / (r * r)
}

/// The orbital frequency `c^3 / (2 pi G M) / (r^(3/2) + a)` for a distant observer, in hertz, with the
/// default settings. It is always positive.
///
/// Units: mass in solar masses, radius in `G M / c^2`. Range: mass above 0, spin from -1 to 1, radius above
/// the photon orbit. Errors: `OutOfRange` naming `mass_msun`, `spin` or `radius_rg`.
///
/// ```
/// let f = ricemath_blackhole::kerr::orbital_frequency_hz(10.0, 0.0, 6.0).unwrap();
/// assert!((f / 220.0 - 1.0).abs() < 0.01);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#orbital_frequency_hz`.
/// - Abramowicz and Fragile 2013, Eq. (36), p. 16 of the arXiv PDF; formula; read: direct.
pub fn orbital_frequency_hz(mass_msun: f64, spin: f64, radius_rg: f64) -> Result<f64, Error> {
    orbital_frequency_hz_with(&Settings::DEFAULT, mass_msun, spin, radius_rg)
}

/// [`orbital_frequency_hz`] with the settings of the caller.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// assert!(kerr::orbital_frequency_hz_with(&Settings::DEFAULT, 10.0, 0.5, 8.0).unwrap() > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Same as `orbital_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn orbital_frequency_hz_with(
    settings: &Settings,
    mass_msun: f64,
    spin: f64,
    radius_rg: f64,
) -> Result<f64, Error> {
    mass_ok(mass_msun)?;
    above_photon(spin, radius_rg)?;
    finite(
        orbital_raw(settings, mass_msun, spin, radius_rg),
        "mass_msun",
    )
}

fn d_orbital(s: &Settings, m: f64, a: f64, r: f64) -> [f64; 3] {
    let g = orbital_raw(s, m, a, r);
    let den = r * sqrt(r) + a;
    [-g / m, -g / den, -g * 1.5 * sqrt(r) / den]
}

/// [`orbital_frequency_hz`] with standard deviations, in the order mass, spin, radius.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured, Settings};
/// let (m, a, r) = (Measured::new(10.0, 1.0).unwrap(), Measured::exact(0.5), Measured::exact(8.0));
/// assert!(kerr::orbital_frequency_hz_u(&Settings::DEFAULT, m, a, r).unwrap().std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `orbital_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn orbital_frequency_hz_u(
    settings: &Settings,
    mass_msun: Measured<f64>,
    spin: Measured<f64>,
    radius_rg: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    orbital_frequency_hz_propagate(
        settings,
        &[mass_msun.value(), spin.value(), radius_rg.value()],
        &[mass_msun.std_dev(), spin.std_dev(), radius_rg.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of [`orbital_frequency_hz`]; the gradient is `[d/d mass_msun, d/d spin, d/d radius_rg]`.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// let p = kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &[10.0, 0.0, 6.0], &[0.0; 3], None).unwrap();
/// assert!(p.gradient[2] < 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `orbital_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn orbital_frequency_hz_propagate(
    settings: &Settings,
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let [m, a, r] = *values;
    let v = orbital_frequency_hz_with(settings, m, a, r)?;
    let lo = photon_orbit_radius_rg(a)?;
    combine(
        v,
        d_orbital(settings, m, a, r),
        values,
        std_devs,
        correlation,
        settings_variance(settings, v, -1.0, 3.0),
        [
            ("mass_msun", 0.0, f64::INFINITY),
            ("spin", -1.0, 1.0),
            ("radius_rg", lo, f64::INFINITY),
        ],
    )
}

/// The radial epicyclic frequency in hertz: [`orbital_frequency_hz`] times
/// `sqrt(1 - 6/r + 8 a r^(-3/2) - 3 a^2/r^2)`, with the default settings. The periastron precession
/// frequency is `orbital_frequency_hz - radial_epicyclic_frequency_hz`.
///
/// Range: the radius is the ISCO radius ([`isco_radius_rg`]) or larger; the result at the ISCO is 0 (a
/// negative rounding error under the root is set to 0). Errors: `OutOfRange` naming `mass_msun`, `spin` or
/// `radius_rg`.
///
/// ```
/// let f = ricemath_blackhole::kerr::radial_epicyclic_frequency_hz(10.0, 0.0, 12.0).unwrap();
/// assert!(f > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#radial_epicyclic_frequency_hz`.
/// - Abramowicz and Fragile 2013, Eq. (39), p. 16 of the arXiv PDF; formula; read: direct.
pub fn radial_epicyclic_frequency_hz(
    mass_msun: f64,
    spin: f64,
    radius_rg: f64,
) -> Result<f64, Error> {
    radial_epicyclic_frequency_hz_with(&Settings::DEFAULT, mass_msun, spin, radius_rg)
}

/// [`radial_epicyclic_frequency_hz`] with the settings of the caller.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// assert_eq!(kerr::radial_epicyclic_frequency_hz_with(&Settings::DEFAULT, 10.0, 0.0, 6.0).unwrap(), 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Same as `radial_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn radial_epicyclic_frequency_hz_with(
    settings: &Settings,
    mass_msun: f64,
    spin: f64,
    radius_rg: f64,
) -> Result<f64, Error> {
    mass_ok(mass_msun)?;
    spin_ok(spin)?;
    let isco = isco_raw(spin);
    if !(radius_rg.is_finite() && radius_rg >= isco) {
        return Err(Error::OutOfRange {
            argument: "radius_rg",
        });
    }
    if radius_rg.partial_cmp(&(isco)) == Some(core::cmp::Ordering::Equal) {
        return Ok(0.0);
    }
    let q = radial_q(spin, radius_rg).max(0.0);
    finite(
        orbital_raw(settings, mass_msun, spin, radius_rg) * sqrt(q),
        "mass_msun",
    )
}

fn d_radial(s: &Settings, m: f64, a: f64, r: f64, v: f64) -> [f64; 3] {
    let isco = isco_raw(a);
    let q = radial_q(a, r);
    let g = orbital_raw(s, m, a, r);
    if r.partial_cmp(&(isco)) == Some(core::cmp::Ordering::Equal) || q <= 0.0 {
        return [0.0, f64::INFINITY, f64::INFINITY];
    }
    let den = r * sqrt(r) + a;
    let sq = sqrt(q);
    let spin_derivative = 8.0 / (r * sqrt(r)) - 6.0 * a / (r * r);
    let radius_derivative =
        6.0 / (r * r) - 12.0 * a / (r * r * sqrt(r)) + 6.0 * a * a / (r * r * r);
    [
        -v / m,
        -g / den * sq + g * spin_derivative / (2.0 * sq),
        -g * 1.5 * sqrt(r) / den * sq + g * radius_derivative / (2.0 * sq),
    ]
}

/// [`radial_epicyclic_frequency_hz`] with standard deviations, in the order mass, spin, radius. At the ISCO
/// the derivatives for spin and radius are infinite.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured, Settings};
/// let (m, a, r) = (Measured::exact(10.0), Measured::exact(0.0), Measured::new(12.0, 0.1).unwrap());
/// assert!(kerr::radial_epicyclic_frequency_hz_u(&Settings::DEFAULT, m, a, r).unwrap().std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `radial_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn radial_epicyclic_frequency_hz_u(
    settings: &Settings,
    mass_msun: Measured<f64>,
    spin: Measured<f64>,
    radius_rg: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    radial_epicyclic_frequency_hz_propagate(
        settings,
        &[mass_msun.value(), spin.value(), radius_rg.value()],
        &[mass_msun.std_dev(), spin.std_dev(), radius_rg.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of [`radial_epicyclic_frequency_hz`]; the gradient is
/// `[d/d mass_msun, d/d spin, d/d radius_rg]`.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// let p = kerr::radial_epicyclic_frequency_hz_propagate(&Settings::DEFAULT, &[10.0, 0.0, 12.0], &[0.0; 3], None).unwrap();
/// assert!(p.gradient[0] < 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `radial_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn radial_epicyclic_frequency_hz_propagate(
    settings: &Settings,
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let [m, a, r] = *values;
    let v = radial_epicyclic_frequency_hz_with(settings, m, a, r)?;
    combine(
        v,
        d_radial(settings, m, a, r, v),
        values,
        std_devs,
        correlation,
        settings_variance(settings, v, -1.0, 3.0),
        [
            ("mass_msun", 0.0, f64::INFINITY),
            ("spin", -1.0, 1.0),
            ("radius_rg", isco_raw(a), f64::INFINITY),
        ],
    )
}

/// The vertical epicyclic frequency in hertz: [`orbital_frequency_hz`] times
/// `sqrt(1 - 4 a r^(-3/2) + 3 a^2/r^2)`, with the default settings. The nodal (Lense-Thirring) precession
/// frequency is `orbital_frequency_hz - vertical_epicyclic_frequency_hz`.
///
/// Range: the radius is above the photon orbit. Errors: `OutOfRange` naming `mass_msun`, `spin` or
/// `radius_rg`.
///
/// ```
/// let f = ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz(10.0, 0.0, 6.0).unwrap();
/// let g = ricemath_blackhole::kerr::orbital_frequency_hz(10.0, 0.0, 6.0).unwrap();
/// assert_eq!(f, g);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#vertical_epicyclic_frequency_hz`.
/// - Abramowicz and Fragile 2013, Eq. (40), p. 16 of the arXiv PDF; formula; read: direct.
pub fn vertical_epicyclic_frequency_hz(
    mass_msun: f64,
    spin: f64,
    radius_rg: f64,
) -> Result<f64, Error> {
    vertical_epicyclic_frequency_hz_with(&Settings::DEFAULT, mass_msun, spin, radius_rg)
}

/// [`vertical_epicyclic_frequency_hz`] with the settings of the caller.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// assert!(kerr::vertical_epicyclic_frequency_hz_with(&Settings::DEFAULT, 10.0, 0.5, 8.0).unwrap() > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Same as `vertical_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn vertical_epicyclic_frequency_hz_with(
    settings: &Settings,
    mass_msun: f64,
    spin: f64,
    radius_rg: f64,
) -> Result<f64, Error> {
    mass_ok(mass_msun)?;
    above_photon(spin, radius_rg)?;
    let q = vertical_q(spin, radius_rg).max(0.0);
    finite(
        orbital_raw(settings, mass_msun, spin, radius_rg) * sqrt(q),
        "mass_msun",
    )
}

fn d_vertical(s: &Settings, m: f64, a: f64, r: f64, v: f64) -> [f64; 3] {
    let q = vertical_q(a, r);
    if q <= 0.0 {
        return [0.0, f64::INFINITY, f64::INFINITY];
    }
    let g = orbital_raw(s, m, a, r);
    let den = r * sqrt(r) + a;
    let sq = sqrt(q);
    let spin_derivative = -4.0 / (r * sqrt(r)) + 6.0 * a / (r * r);
    let radius_derivative = 6.0 * a / (r * r * sqrt(r)) - 6.0 * a * a / (r * r * r);
    [
        -v / m,
        -g / den * sq + g * spin_derivative / (2.0 * sq),
        -g * 1.5 * sqrt(r) / den * sq + g * radius_derivative / (2.0 * sq),
    ]
}

/// [`vertical_epicyclic_frequency_hz`] with standard deviations, in the order mass, spin, radius.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured, Settings};
/// let (m, a, r) = (Measured::exact(10.0), Measured::new(0.5, 0.01).unwrap(), Measured::exact(8.0));
/// assert!(kerr::vertical_epicyclic_frequency_hz_u(&Settings::DEFAULT, m, a, r).unwrap().std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `vertical_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn vertical_epicyclic_frequency_hz_u(
    settings: &Settings,
    mass_msun: Measured<f64>,
    spin: Measured<f64>,
    radius_rg: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    vertical_epicyclic_frequency_hz_propagate(
        settings,
        &[mass_msun.value(), spin.value(), radius_rg.value()],
        &[mass_msun.std_dev(), spin.std_dev(), radius_rg.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of [`vertical_epicyclic_frequency_hz`]; the gradient is
/// `[d/d mass_msun, d/d spin, d/d radius_rg]`.
///
/// ```
/// use ricemath_blackhole::{kerr, Settings};
/// let p = kerr::vertical_epicyclic_frequency_hz_propagate(&Settings::DEFAULT, &[10.0, 0.5, 8.0], &[0.0; 3], None).unwrap();
/// assert!(p.gradient[2] < 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `vertical_epicyclic_frequency_hz` in value, units, range and errors; see its method and sources.
pub fn vertical_epicyclic_frequency_hz_propagate(
    settings: &Settings,
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let [m, a, r] = *values;
    let v = vertical_epicyclic_frequency_hz_with(settings, m, a, r)?;
    let lo = photon_orbit_radius_rg(a)?;
    combine(
        v,
        d_vertical(settings, m, a, r, v),
        values,
        std_devs,
        correlation,
        settings_variance(settings, v, -1.0, 3.0),
        [
            ("mass_msun", 0.0, f64::INFINITY),
            ("spin", -1.0, 1.0),
            ("radius_rg", lo, f64::INFINITY),
        ],
    )
}

// ---------------------------------------------------------------------------------------------------
// j. spin from efficiency

fn efficiency_bounds() -> (f64, f64) {
    let slack = 8.0 * f64::EPSILON;
    (
        1.0 - sqrt(ratio(25, 27)) - slack,
        1.0 - sqrt(ratio(1, 3)) + slack,
    )
}

/// The spin that has the given [`isco_efficiency`], in closed form: `r = 2 / (3 eta (2 - eta))`, then
/// `a = (sqrt(r)/3) (4 - sqrt(3 r - 2))`. The result is kept from -1 to 1 at the ends.
///
/// Range: efficiency from `1 - sqrt(25/27)` (spin -1) to `1 - sqrt(1/3)` (spin 1), both ends included.
/// Errors: `OutOfRange { argument: "efficiency" }`.
///
/// ```
/// use ricemath_blackhole::kerr;
/// let eta = kerr::isco_efficiency(0.7).unwrap();
/// assert!((kerr::spin_from_isco_efficiency(eta).unwrap() - 0.7).abs() < 1e-12);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/kerr.md#spin_from_isco_efficiency`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn spin_from_isco_efficiency(efficiency: f64) -> Result<f64, Error> {
    let (lo, hi) = efficiency_bounds();
    if !(efficiency.is_finite() && efficiency >= lo && efficiency <= hi) {
        return Err(Error::OutOfRange {
            argument: "efficiency",
        });
    }
    let r = 2.0 / (3.0 * efficiency * (2.0 - efficiency));
    let s = sqrt((3.0 * r - 2.0).max(0.0));
    Ok((sqrt(r) * (4.0 - s) / 3.0).clamp(-1.0, 1.0))
}

fn d_spin_from_efficiency(eta: f64) -> f64 {
    let r = 2.0 / (3.0 * eta * (2.0 - eta));
    let dr = -r * 2.0 * (1.0 - eta) / (eta * (2.0 - eta));
    let s = sqrt(3.0 * r - 2.0);
    ((4.0 - s) / (6.0 * sqrt(r)) - sqrt(r) / (2.0 * s)) * dr
}

/// [`spin_from_isco_efficiency`] with a standard deviation.
///
/// ```
/// use ricemath_blackhole::{kerr, Measured};
/// let u = kerr::spin_from_isco_efficiency_u(Measured::new(0.1, 0.005).unwrap()).unwrap();
/// assert!(u.std_dev > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `spin_from_isco_efficiency` in value, units, range and errors; see its method and sources.
pub fn spin_from_isco_efficiency_u(
    efficiency: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    spin_from_isco_efficiency_propagate(&[efficiency.value()], &[efficiency.std_dev()], None)
        .map(unc)
}

/// The low-level form of [`spin_from_isco_efficiency`]; the gradient is `[d spin / d efficiency]`.
///
/// ```
/// let p = ricemath_blackhole::kerr::spin_from_isco_efficiency_propagate(&[0.1], &[0.0], None).unwrap();
/// assert!(p.gradient[0] > 0.0);
/// ```
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `spin_from_isco_efficiency` in value, units, range and errors; see its method and sources.
pub fn spin_from_isco_efficiency_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let v = spin_from_isco_efficiency(values[0])?;
    let (lo, hi) = efficiency_bounds();
    combine(
        v,
        [d_spin_from_efficiency(values[0])],
        values,
        std_devs,
        correlation,
        0.0,
        [("efficiency", lo, hi)],
    )
}

#[rustfmt::skip]
#[path = "generated/kerr.rs"]
mod forms;
pub use forms::*;

#[cfg(test)]
mod variance_overflow_tests {
    use super::{UncertainError, combine};

    fn run<const N: usize>(
        gradient: [f64; N],
        std_devs: [f64; N],
        correlation: Option<[[f64; N]; N]>,
    ) -> Result<f64, UncertainError> {
        let values = [1.0; N];
        let limits = [("input", 0.0, 2.0); N];
        combine(
            1.0,
            gradient,
            &values,
            &std_devs,
            correlation.as_ref(),
            0.0,
            limits,
        )
        .map(|result| result.output.std_dev)
    }

    #[test]
    fn overflowed_variance_uses_scaled_sum() {
        assert_eq!(run([1.0e200, 1.0], [0.0, 1.0], None).unwrap(), 1.0);
        let r = [[1.0, -0.5], [-0.5, 1.0]];
        let got = run([1.0e200, 1.0e200], [1.0, 1.0], Some(r)).unwrap();
        assert!((got / 1.0e200 - 1.0).abs() < 1.0e-14);
        assert!((run([3.0, 4.0], [1.0, 2.0], None).unwrap() - libm::sqrt(73.0)).abs() < 1.0e-14);
    }
}

