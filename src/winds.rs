//! Wind feedback of a black hole: the critical mass of a momentum-driven shell and the speeds of an
//! energy-driven shell, for an isothermal sphere with one-dimensional velocity dispersion `sigma`.
//!
//! The opacity is electron scattering, `kappa = sigma_T / (m_p mu_e)`, with the setting
//! `electron_mean_molecular_weight`. The efficiency `eta` of the wind is the setting `radiative_efficiency`.
//! Each equation is derived here from the shell definitions of records `kp15_momentum_shell`,
//! `zk12_energy_shell_speed` and `kp15_outflow_velocity`; the code was not compared with the papers
//! (`read: none`, `locator: missing`, see `PROVENANCE.md`).
//!
//! Each function has the plain call, `_with` (settings of the caller), `_u` (inputs with a standard
//! deviation) and `_propagate` (value, exact gradient and a correlation matrix).


use crate::accretion::{Eval, finite, measured_forms, positive, svar, unc};
use crate::kerr::combine;
use crate::{Error, Measured, Propagated, Settings, Uncertain, UncertainError};
use core::f64::consts::PI;
use libm::cbrt;

const INF: f64 = f64::INFINITY;
const M_PER_KM: f64 = 1.0e3;

fn setting_mu_e(s: &Settings) -> Result<f64, Error> {
    let v = s.electron_mean_molecular_weight.value();
    if v.is_finite() && (1.0..=2.5).contains(&v) {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "electron_mean_molecular_weight",
        })
    }
}

fn setting_eta(s: &Settings) -> Result<f64, Error> {
    let v = s.radiative_efficiency.value();
    if v.is_finite() && v > 0.0 && v < 1.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "radiative_efficiency",
        })
    }
}

fn gas_fraction(v: f64) -> Result<(), Error> {
    if v.is_finite() && v > 0.0 && v <= 1.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "gas_fraction",
        })
    }
}

// ---------------------------------------------------------------------------------------------------
// a. momentum-driven critical mass

fn eval_m_sigma(s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    let (sig, f) = (x[0], x[1]);
    positive(sig, "velocity_dispersion_km_s")?;
    gas_fraction(f)?;
    let mu = setting_mu_e(s)?;
    let k = &s.constants;
    let v = sig * M_PER_KM;
    // f kappa v^4 / (pi G^2) / M_sun, with G M_sun = solar_mass_parameter: G^2 M_sun = G (G M_sun).
    let kappa = k.thomson_cross_section.value() / (k.proton_mass.value() * mu);
    let v2 = v * v;
    let value = f * kappa * v2 * v2
        / (PI * k.gravitational_constant.value() * k.solar_mass_parameter.value());
    Ok(Eval {
        value,
        grad: [4.0 * value / sig, value / f],
        svar: svar(
            value,
            &[
                (1.0, k.thomson_cross_section),
                (-1.0, k.proton_mass),
                (-1.0, s.electron_mean_molecular_weight),
                (-1.0, k.gravitational_constant),
                (-1.0, k.solar_mass_parameter),
            ],
        ),
        limits: [
            ("velocity_dispersion_km_s", 0.0, INF),
            ("gas_fraction", 0.0, 1.0),
        ],
    })
}

/// The critical mass `M_sigma = f_g kappa sigma^4 / (pi G^2)` of a momentum-driven shell, in solar masses
/// (record `kp15_momentum_shell`; derived, `read: none`, `locator: missing`).
///
/// Units: `sigma` in km/s; result in solar masses. Range: `sigma` above 0; `gas_fraction` above 0 and at
/// most 1. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let m = ricemath_blackhole::winds::momentum_driven_critical_mass_msun(200.0, 0.16).unwrap();
/// assert!(m > 1.0e7 && m < 1.0e9);
/// ```
///
/// # References
///
/// Method: `docs/methods/winds.md#momentum_driven_critical_mass_msun`.
/// - King and Pounds 2015, Eq. (39), p. 24 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn momentum_driven_critical_mass_msun(
    velocity_dispersion_km_s: f64,
    gas_fraction: f64,
) -> Result<f64, Error> {
    momentum_driven_critical_mass_msun_with(
        &Settings::DEFAULT,
        velocity_dispersion_km_s,
        gas_fraction,
    )
}

measured_forms! {
    plain momentum_driven_critical_mass_msun, with momentum_driven_critical_mass_msun_with, u momentum_driven_critical_mass_msun_u, propagate momentum_driven_critical_mass_msun_propagate,
    eval eval_m_sigma, n 2, args (velocity_dispersion_km_s, gas_fraction)
}

// ---------------------------------------------------------------------------------------------------
// b. energy-driven shell speed

fn eval_shell(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    let (sig, l, q) = (x[0], x[1], x[2]);
    positive(sig, "velocity_dispersion_km_s")?;
    positive(l, "eddington_ratio")?;
    positive(q, "gas_fraction_ratio")?;
    let eta = setting_eta(s)?;
    let c = s.constants.speed_of_light.value() / M_PER_KM; // km/s
    let value = cbrt(2.0 * eta * l * q * sig * sig * c / 3.0);
    Ok(Eval {
        value,
        grad: [
            2.0 * value / (3.0 * sig),
            value / (3.0 * l),
            value / (3.0 * q),
        ],
        svar: svar(
            value,
            &[
                (1.0 / 3.0, s.radiative_efficiency),
                (1.0 / 3.0, s.constants.speed_of_light),
            ],
        ),
        limits: [
            ("velocity_dispersion_km_s", 0.0, INF),
            ("eddington_ratio", 0.0, INF),
            ("gas_fraction_ratio", 0.0, INF),
        ],
    })
}

/// The speed of an energy-driven shell, `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, with `eta` the setting
/// `radiative_efficiency`, `l` the Eddington ratio and `q = f_c / f_g` (record `zk12_energy_shell_speed`;
/// derived, `read: none`, `locator: missing`). It uses the equation, not the rounded number of the record.
///
/// Units: `sigma` in km/s; result in km/s. Range: each argument above 0. Errors: `OutOfRange` (also for a
/// setting); `NotFinite`.
///
/// ```
/// let v = ricemath_blackhole::winds::energy_driven_shell_speed_km_s(200.0, 1.0, 1.0).unwrap();
/// assert!((v / 925.0 - 1.0).abs() < 0.02);
/// ```
///
/// # References
///
/// Method: `docs/methods/winds.md#energy_driven_shell_speed_km_s`.
/// - Zubovas and King 2012, Eq. (6), p. 3 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn energy_driven_shell_speed_km_s(
    velocity_dispersion_km_s: f64,
    eddington_ratio: f64,
    gas_fraction_ratio: f64,
) -> Result<f64, Error> {
    energy_driven_shell_speed_km_s_with(
        &Settings::DEFAULT,
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio,
    )
}

measured_forms! {
    plain energy_driven_shell_speed_km_s, with energy_driven_shell_speed_km_s_with, u energy_driven_shell_speed_km_s_u, propagate energy_driven_shell_speed_km_s_propagate,
    eval eval_shell, n 3, args (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)
}

// ---------------------------------------------------------------------------------------------------
// c. outer shock speed

fn eval_outflow(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let gamma = x[3];
    if !(gamma.is_finite() && (1.0..=5.0 / 3.0).contains(&gamma)) {
        return Err(Error::OutOfRange {
            argument: "adiabatic_index",
        });
    }
    let e = eval_shell(s, &[x[0], x[1], x[2]])?;
    let h = f64::midpoint(gamma, 1.0);
    Ok(Eval {
        value: e.value * h,
        grad: [e.grad[0] * h, e.grad[1] * h, e.grad[2] * h, e.value / 2.0],
        svar: e.svar * h * h,
        limits: [
            e.limits[0],
            e.limits[1],
            e.limits[2],
            ("adiabatic_index", 1.0, 5.0 / 3.0),
        ],
    })
}

/// The speed of the outer shock of an energy-driven outflow, the result of
/// [`energy_driven_shell_speed_km_s`] times `(gamma + 1) / 2`, in km/s (record `kp15_outflow_velocity`;
/// derived, `read: none`, `locator: missing`). The index has no default; 5/3 is a monatomic gas.
///
/// Units: `sigma` in km/s; result in km/s. Range: `sigma`, Eddington ratio and gas fraction ratio above 0;
/// `adiabatic_index` from 1 to 5/3. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let v = ricemath_blackhole::winds::energy_driven_outflow_speed_km_s(200.0, 1.0, 1.0, 5.0 / 3.0).unwrap();
/// assert!((v / 1230.0 - 1.0).abs() < 0.02);
/// ```
///
/// # References
///
/// Method: `docs/methods/winds.md#energy_driven_outflow_speed_km_s`.
/// - King and Pounds 2015, missing; see-also; read: none.
/// - Zubovas and King 2012, missing; see-also; read: none.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn energy_driven_outflow_speed_km_s(
    velocity_dispersion_km_s: f64,
    eddington_ratio: f64,
    gas_fraction_ratio: f64,
    adiabatic_index: f64,
) -> Result<f64, Error> {
    energy_driven_outflow_speed_km_s_with(
        &Settings::DEFAULT,
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio,
        adiabatic_index,
    )
}

measured_forms! {
    plain energy_driven_outflow_speed_km_s, with energy_driven_outflow_speed_km_s_with, u energy_driven_outflow_speed_km_s_u, propagate energy_driven_outflow_speed_km_s_propagate,
    eval eval_outflow, n 4, args (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)
}

#[rustfmt::skip]
#[path = "generated/winds.rs"]
mod forms;
pub use forms::*;
