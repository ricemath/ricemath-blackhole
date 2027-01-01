//! Accretion flows: the Eddington limit, the thin disc, disc time scales, the Toomre parameter and the
//! Bondi and Bondi-Hoyle-Lyttleton rates.
//!
//! `G M` is `constants.solar_mass_parameter` times the mass in solar masses. A rate in solar masses for each
//! Julian year uses `Constants::solar_mass()` and `constants.julian_year`. Densities are in kg/m^3 and speeds in
//! m/s (the names give no unit). A radius named `radius_rg` or `inner_radius_rg` is in units of `G M / c^2`.
//! 1 W is 1e7 erg/s.
//!
//! Method: the functions marked "derived" are derived from the definition of the function (energy balance of a
//! steady thin disc, the steady spherical inflow of a polytropic gas). No fitted constant is used. The
//! documents of the planner records are cited with `read: none` and `locator: missing`.
//!
//! Settings used: `electron_mean_molecular_weight`, `eddington_rate_efficiency`, `bondi_radius_factor`,
//! `bondi_hoyle_factor` and the constants.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]

use crate::exact::ratio;
use crate::kerr::{Limit, combine};
use crate::{Error, Measured, Propagated, Settings, Uncertain, UncertainError};
use core::f64::consts::PI;
use libm::{exp, log, log1p, sqrt};

const ERG_PER_W: f64 = 1e7;
const INF: f64 = f64::INFINITY;

pub(crate) fn positive(v: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() && v > 0.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

pub(crate) fn not_negative(v: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() && v >= 0.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

pub(crate) fn unit_interval(v: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() && v > 0.0 && v <= 1.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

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

fn setting_efficiency(s: &Settings) -> Result<f64, Error> {
    let v = s.eddington_rate_efficiency.value();
    unit_interval(v, "eddington_rate_efficiency")?;
    Ok(v)
}

/// The variance of a result from the settings. Each term is a power `p` of a setting with the value
/// `v` and the standard deviation `sd`: the result goes as `v^p`.
pub(crate) fn svar(value: f64, terms: &[(f64, Measured<f64>)]) -> f64 {
    let mut sum = 0.0;
    for (p, m) in terms {
        let a = p * m.std_dev() / m.value();
        sum += a * a;
    }
    value * value * sum
}

pub(crate) struct Eval<const N: usize> {
    pub(crate) value: f64,
    pub(crate) grad: [f64; N],
    pub(crate) svar: f64,
    pub(crate) limits: [Limit; N],
}

pub(crate) fn unc<const N: usize>(p: Propagated<f64, N>) -> Uncertain<f64> {
    p.output
}

pub(crate) fn finite(value: f64) -> Result<f64, Error> {
    if value.is_finite() {
        Ok(value)
    } else {
        Err(Error::NotFinite { argument: "result" })
    }
}

/// Writes the plain call, `_with`, `_u` and `_propagate` of one function from its `eval` function.
macro_rules! measured_forms {
    (
        plain $plain:ident, with $with:ident, u $u:ident, propagate $prop:ident,
        eval $eval:ident, n $n:literal, args ($($a:ident),+)
    ) => {
        #[doc = concat!("`", stringify!($plain), "` with the settings of the caller. Same units, range and errors; \
                         `OutOfRange` also for a setting outside its range.")]
        ///
        /// # Errors
        /// Returns an error when an input or a setting is outside its supported range.
        pub fn $with(settings: &Settings, $($a: f64),+) -> Result<f64, Error> {
            finite($eval(settings, &[$($a),+])?.value)
        }

        #[doc = concat!("`", stringify!($plain), "` with one `Measured` for each input: the result and its \
                         standard deviation (inputs and settings), with a `near_limit` warning when an input is \
                         within 2 standard deviations of its limit. The value equals the plain result.")]
        ///
        /// # Errors
        /// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
        pub fn $u(settings: &Settings, $($a: Measured<f64>),+) -> Result<Uncertain<f64>, UncertainError> {
            $prop(settings, &[$($a.value()),+], &[$($a.std_dev()),+], None).map(unc)
        }

        #[doc = concat!("The low-level form of `", stringify!($plain), "`: values, standard deviations and an \
                         optional correlation matrix; gives the exact gradient. A derivative that is not \
                         finite gives `Unavailable` when its input has a standard deviation above 0.")]
        ///
        /// # Errors
        /// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
        pub fn $prop(
            settings: &Settings,
            values: &[f64; $n],
            std_devs: &[f64; $n],
            correlation: Option<&[[f64; $n]; $n]>,
        ) -> Result<Propagated<f64, $n>, UncertainError> {
            let e = $eval(settings, values)?;
            finite(e.value)?;
            combine(e.value, e.grad, values, std_devs, correlation, e.svar, e.limits)
        }
    };
}

pub(crate) use measured_forms;

// ---------------------------------------------------------------------------------------------------
// a. Eddington luminosity

fn eval_l_edd(s: &Settings, x: impl core::borrow::Borrow<[f64; 1]>) -> Result<Eval<1>, Error> {
    let x = x.borrow();
    let m = x[0];
    positive(m, "mass_msun")?;
    let mu_e = setting_mu_e(s)?;
    let k = &s.constants;
    let watt = 4.0
        * PI
        * k.solar_mass_parameter.value()
        * m
        * k.proton_mass.value()
        * k.speed_of_light.value()
        * mu_e
        / k.thomson_cross_section.value();
    let value = watt * ERG_PER_W;
    Ok(Eval {
        value,
        grad: [value / m],
        svar: svar(
            value,
            &[
                (1.0, k.solar_mass_parameter),
                (1.0, k.proton_mass),
                (1.0, k.speed_of_light),
                (-1.0, k.thomson_cross_section),
                (1.0, s.electron_mean_molecular_weight),
            ],
        ),
        limits: [("mass_msun", 0.0, INF)],
    })
}

/// The Eddington luminosity `4 pi G M m_p c mu_e / sigma_T` in erg/s (record `eddington_pure_h`), with the
/// default settings. `mu_e` is the setting `electron_mean_molecular_weight` (1 for pure ionized hydrogen).
///
/// Units: mass in solar masses; result in erg/s. Range: mass above 0. Errors: `OutOfRange` for
/// `mass_msun`, or for the setting; `NotFinite` for an overflow.
///
/// ```
/// let l = ricemath_blackhole::accretion::eddington_luminosity_erg_s(1.0).unwrap();
/// assert!(l > 1.25e38 && l < 1.27e38);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#eddington_luminosity_erg_s`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn eddington_luminosity_erg_s(mass_msun: f64) -> Result<f64, Error> {
    eddington_luminosity_erg_s_with(&Settings::DEFAULT, mass_msun)
}

measured_forms! {
    plain eddington_luminosity_erg_s, with eddington_luminosity_erg_s_with, u eddington_luminosity_erg_s_u, propagate eddington_luminosity_erg_s_propagate,
    eval eval_l_edd, n 1, args (mass_msun)
}

// ---------------------------------------------------------------------------------------------------
// b. Eddington accretion rate

pub(crate) fn eval_mdot_edd(
    s: &Settings,
    x: impl core::borrow::Borrow<[f64; 1]>,
) -> Result<Eval<1>, Error> {
    let x = x.borrow();
    let m = x[0];
    positive(m, "mass_msun")?;
    let mu_e = setting_mu_e(s)?;
    let eta = setting_efficiency(s)?;
    let k = &s.constants;
    let c = k.speed_of_light.value();
    let watt = 4.0 * PI * k.solar_mass_parameter.value() * m * k.proton_mass.value() * c * mu_e
        / k.thomson_cross_section.value();
    let kg_s = watt / (eta * c * c);
    let value = kg_s * k.julian_year.value() / k.solar_mass().value();
    Ok(Eval {
        value,
        grad: [value / m],
        svar: svar(
            value,
            &[
                (1.0, k.gravitational_constant),
                (1.0, k.proton_mass),
                (-1.0, k.speed_of_light),
                (-1.0, k.thomson_cross_section),
                (1.0, k.julian_year),
                (1.0, s.electron_mean_molecular_weight),
                (-1.0, s.eddington_rate_efficiency),
            ],
        ),
        limits: [("mass_msun", 0.0, INF)],
    })
}

/// The Eddington accretion rate in solar masses for each Julian year (derived): the Eddington
/// luminosity divided by `eddington_rate_efficiency c^2` (record `yn14_mdot_edd`: the efficiency 0.1 gives
/// `10 L_Edd / c^2`; the efficiency 1 gives `L_Edd / c^2`).
///
/// Units: mass in solar masses; result in solar masses for each year. Range: mass above 0. Errors:
/// `OutOfRange` for `mass_msun`, or for a setting; `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr(1.0e8).unwrap();
/// assert!(r > 2.0 && r < 3.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#eddington_accretion_rate_msun_yr`.
/// - Yuan and Narayan 2014, missing; see-also; read: none.
pub fn eddington_accretion_rate_msun_yr(mass_msun: f64) -> Result<f64, Error> {
    eddington_accretion_rate_msun_yr_with(&Settings::DEFAULT, mass_msun)
}

measured_forms! {
    plain eddington_accretion_rate_msun_yr, with eddington_accretion_rate_msun_yr_with, u eddington_accretion_rate_msun_yr_u, propagate eddington_accretion_rate_msun_yr_propagate,
    eval eval_mdot_edd, n 1, args (mass_msun)
}

// ---------------------------------------------------------------------------------------------------
// c, d. thin disc

struct Flux {
    flux: f64,
    grad: [f64; 4],
}

fn flux_of(st: &Settings, m: f64, mdot: f64, r: f64, rin: f64) -> Result<Flux, Error> {
    positive(m, "mass_msun")?;
    not_negative(mdot, "accretion_rate_msun_yr")?;
    if !(rin.is_finite() && rin >= 1.0) {
        return Err(Error::OutOfRange {
            argument: "inner_radius_rg",
        });
    }
    if !(r.is_finite() && r >= rin) {
        return Err(Error::OutOfRange {
            argument: "radius_rg",
        });
    }
    let k = &st.constants;
    let gm = k.solar_mass_parameter.value() * m;
    let c = k.speed_of_light.value();
    let radius = r * gm / (c * c);
    let per_rate = 3.0 * gm * (k.solar_mass().value() / k.julian_year.value())
        / (8.0 * PI * radius * radius * radius);
    let base = per_rate * mdot;
    let s = sqrt(rin / r);
    // 1 - s = (r - r_in) / (r (1 + s)): no cancellation near the inner edge.
    let one_minus_s = (r - rin) / (r * (1.0 + s));
    let flux = base * one_minus_s;
    Ok(Flux {
        flux,
        grad: [
            -2.0 * flux / m,
            per_rate * one_minus_s,
            base * (3.5 * s - 3.0) / r,
            -base / (2.0 * s * r),
        ],
    })
}

const FLUX_ARGS: [&str; 4] = [
    "mass_msun",
    "accretion_rate_msun_yr",
    "radius_rg",
    "inner_radius_rg",
];

fn disc_limits(rin: f64) -> [Limit; 4] {
    [
        (FLUX_ARGS[0], 0.0, INF),
        (FLUX_ARGS[1], 0.0, INF),
        (FLUX_ARGS[2], rin, INF),
        (FLUX_ARGS[3], 1.0, INF),
    ]
}

fn eval_flux(st: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let f = flux_of(st, x[0], x[1], x[2], x[3])?;
    let k = &st.constants;
    Ok(Eval {
        value: f.flux,
        grad: f.grad,
        svar: svar(
            f.flux,
            &[
                (-1.0, k.solar_mass_parameter),
                (6.0, k.speed_of_light),
                (-1.0, k.gravitational_constant),
                (-1.0, k.julian_year),
            ],
        ),
        limits: disc_limits(x[3]),
    })
}

/// The energy that one face of a steady Newtonian thin disc with no torque at its inner edge radiates, in
/// W/m^2 (derived): `3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r))`, with `R = r G M / c^2` in metres.
/// The result at `r = r_in` is 0. The inner radius is usually the innermost stable orbit
/// (`kerr::isco_radius_rg`). The formula has no relativistic correction.
///
/// Units: mass in solar masses; rate in solar masses for each year; radii in `G M / c^2`; result in W/m^2.
/// Range: mass above 0, rate 0 or larger, `inner_radius_rg` 1 or larger, `radius_rg` at least
/// `inner_radius_rg`. Errors: `OutOfRange` with the name of the argument; `NotFinite`.
///
/// ```
/// use ricemath_blackhole::accretion::thin_disc_flux;
/// assert_eq!(thin_disc_flux(10.0, 1e-8, 6.0, 6.0).unwrap(), 0.0);
/// assert!(thin_disc_flux(10.0, 1e-8, 12.0, 6.0).unwrap() > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#thin_disc_flux`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn thin_disc_flux(
    mass_msun: f64,
    accretion_rate_msun_yr: f64,
    radius_rg: f64,
    inner_radius_rg: f64,
) -> Result<f64, Error> {
    thin_disc_flux_with(
        &Settings::DEFAULT,
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg,
    )
}

measured_forms! {
    plain thin_disc_flux, with thin_disc_flux_with, u thin_disc_flux_u, propagate thin_disc_flux_propagate,
    eval eval_flux, n 4, args (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)
}

fn eval_temperature(st: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let f = flux_of(st, x[0], x[1], x[2], x[3])?;
    let k = &st.constants;
    let t = sqrt(sqrt(f.flux / k.stefan_boltzmann_constant.value()));
    let mut grad = [0.0; 4];
    if f.flux > 0.0 {
        for (target, source) in grad.iter_mut().zip(f.grad) {
            *target = t / (4.0 * f.flux) * source;
        }
    } else {
        // T is 0 and goes as the fourth root of (rate) and of (r - r_in): no finite derivative there.
        grad[1] = if x[1] == 0.0 { INF } else { 0.0 };
        if x[2].partial_cmp(&x[3]) == Some(core::cmp::Ordering::Equal) {
            grad[2] = INF;
            grad[3] = -INF;
        }
    }
    Ok(Eval {
        value: t,
        grad,
        svar: svar(
            t,
            &[
                (-0.25, k.solar_mass_parameter),
                (1.5, k.speed_of_light),
                (-0.25, k.gravitational_constant),
                (-0.25, k.julian_year),
                (-0.25, k.stefan_boltzmann_constant),
            ],
        ),
        limits: disc_limits(x[3]),
    })
}

/// The effective temperature of the thin disc in K (derived): `(F / sigma_SB)^(1/4)` with `F` from
/// [`thin_disc_flux`] and no colour correction. The result at `r = r_in` is 0; its derivative there is not
/// finite (the same at a rate of 0), so the `_u` and `_propagate` forms give `Unavailable` there when the
/// input with the infinite derivative has a standard deviation above 0.
///
/// Units and range: as `thin_disc_flux`; result in K. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// use ricemath_blackhole::accretion::thin_disc_temperature;
/// assert_eq!(thin_disc_temperature(10.0, 1e-8, 6.0, 6.0).unwrap(), 0.0);
/// assert!(thin_disc_temperature(10.0, 1e-8, 9.0, 6.0).unwrap() > 1e6);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#thin_disc_temperature`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn thin_disc_temperature(
    mass_msun: f64,
    accretion_rate_msun_yr: f64,
    radius_rg: f64,
    inner_radius_rg: f64,
) -> Result<f64, Error> {
    thin_disc_temperature_with(
        &Settings::DEFAULT,
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg,
    )
}

measured_forms! {
    plain thin_disc_temperature, with thin_disc_temperature_with, u thin_disc_temperature_u, propagate thin_disc_temperature_propagate,
    eval eval_temperature, n 4, args (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)
}

// ---------------------------------------------------------------------------------------------------
// e. viscous time

fn eval_viscous(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let (m, r, alpha, h) = (x[0], x[1], x[2], x[3]);
    positive(m, "mass_msun")?;
    positive(r, "radius_rg")?;
    unit_interval(alpha, "viscosity_alpha")?;
    unit_interval(h, "aspect_ratio")?;
    let k = &s.constants;
    let c = k.speed_of_light.value();
    // 1 / (alpha h^2 Omega) with Omega = c^3 / (G M r^(3/2)).
    let t = r * sqrt(r) * k.solar_mass_parameter.value() * m
        / (alpha * h * h * c * c * c)
        / k.julian_year.value();
    Ok(Eval {
        value: t,
        grad: [t / m, 1.5 * t / r, -t / alpha, -2.0 * t / h],
        svar: svar(
            t,
            &[
                (1.0, k.solar_mass_parameter),
                (-3.0, k.speed_of_light),
                (-1.0, k.julian_year),
            ],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("radius_rg", 0.0, INF),
            ("viscosity_alpha", 0.0, 1.0),
            ("aspect_ratio", 0.0, 1.0),
        ],
    })
}

/// The viscous time `R^2 / nu` in Julian years (derived), with `nu = alpha c_s H`, `H = c_s / Omega`, which
/// is `1 / (alpha (H/R)^2 Omega)` with the Newtonian `Omega = sqrt(G M / R^3)` and `R = r G M / c^2`.
/// `aspect_ratio` 1 gives the thermal time `1 / (alpha Omega)`; both last arguments equal to 1 give the
/// dynamical time `1 / Omega`. The two last arguments have no default.
///
/// Units: mass in solar masses; radius in `G M / c^2`; result in Julian years. Range: mass and radius above
/// 0; `viscosity_alpha` and `aspect_ratio` above 0 and at most 1. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// use ricemath_blackhole::accretion::disc_viscous_time_yr;
/// let dynamical = disc_viscous_time_yr(10.0, 100.0, 1.0, 1.0).unwrap();
/// let viscous = disc_viscous_time_yr(10.0, 100.0, 0.1, 0.1).unwrap();
/// assert!((viscous / dynamical - 1.0e3).abs() < 1e-9 * 1.0e3);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#disc_viscous_time_yr`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn disc_viscous_time_yr(
    mass_msun: f64,
    radius_rg: f64,
    viscosity_alpha: f64,
    aspect_ratio: f64,
) -> Result<f64, Error> {
    disc_viscous_time_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        radius_rg,
        viscosity_alpha,
        aspect_ratio,
    )
}

measured_forms! {
    plain disc_viscous_time_yr, with disc_viscous_time_yr_with, u disc_viscous_time_yr_u, propagate disc_viscous_time_yr_propagate,
    eval eval_viscous, n 4, args (mass_msun, radius_rg, viscosity_alpha, aspect_ratio)
}

// ---------------------------------------------------------------------------------------------------
// f. Toomre Q

fn eval_toomre(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    positive(x[0], "sound_speed")?;
    positive(x[1], "epicyclic_frequency")?;
    positive(x[2], "surface_density")?;
    let g = s.constants.gravitational_constant;
    let q = x[0] * x[1] / (PI * g.value() * x[2]);
    Ok(Eval {
        value: q,
        grad: [q / x[0], q / x[1], -q / x[2]],
        svar: svar(q, &[(-1.0, g)]),
        limits: [
            ("sound_speed", 0.0, INF),
            ("epicyclic_frequency", 0.0, INF),
            ("surface_density", 0.0, INF),
        ],
    })
}

/// The Toomre parameter of a gas disc (derived): `c_s kappa / (pi G Sigma)`. The value 1 is the limit of
/// stability for ring-shaped disturbances of a thin gas disc. In a Kepler disc `kappa` is the angular
/// frequency.
///
/// Units: sound speed in m/s, `epicyclic_frequency` in rad/s, surface density in kg/m^2; the result has no
/// unit. Range: each argument above 0. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let q = ricemath_blackhole::accretion::toomre_q_gas(1.0e4, 1.0e-10, 1.0e3).unwrap();
/// assert!(q > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#toomre_q_gas`.
/// Kind: definition; the method section gives the source or the derivation.
pub fn toomre_q_gas(
    sound_speed: f64,
    epicyclic_frequency: f64,
    surface_density: f64,
) -> Result<f64, Error> {
    toomre_q_gas_with(
        &Settings::DEFAULT,
        sound_speed,
        epicyclic_frequency,
        surface_density,
    )
}

measured_forms! {
    plain toomre_q_gas, with toomre_q_gas_with, u toomre_q_gas_u, propagate toomre_q_gas_propagate,
    eval eval_toomre, n 3, args (sound_speed, epicyclic_frequency, surface_density)
}

// ---------------------------------------------------------------------------------------------------
// g. Bondi radius

fn eval_bondi_radius(s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    positive(x[0], "mass_msun")?;
    positive(x[1], "sound_speed")?;
    let f = s.bondi_radius_factor.value();
    if !(f.is_finite() && (1.0..=2.0).contains(&f)) {
        return Err(Error::OutOfRange {
            argument: "bondi_radius_factor",
        });
    }
    let gm = s.constants.solar_mass_parameter;
    let v = f * gm.value() * x[0] / (x[1] * x[1]);
    Ok(Eval {
        value: v,
        grad: [v / x[0], -2.0 * v / x[1]],
        svar: svar(v, &[(1.0, gm), (1.0, s.bondi_radius_factor)]),
        limits: [("mass_msun", 0.0, INF), ("sound_speed", 0.0, INF)],
    })
}

/// The Bondi radius `bondi_radius_factor G M / c_s^2` in metres (record `edgar04_bondi_radius`). The
/// record evaluates the sound speed at the Bondi radius itself; this function uses the value that the
/// caller gives.
///
/// Units: mass in solar masses, sound speed in m/s, result in metres. Range: both above 0. Errors:
/// `OutOfRange`; `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::accretion::bondi_radius(1.0e6, 1.0e5).unwrap();
/// assert!(r > 1.0e16);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#bondi_radius`.
/// - Edgar 2004, Eq. (30), p. 9 of the arXiv PDF; formula; read: direct.
pub fn bondi_radius(mass_msun: f64, sound_speed: f64) -> Result<f64, Error> {
    bondi_radius_with(&Settings::DEFAULT, mass_msun, sound_speed)
}

measured_forms! {
    plain bondi_radius, with bondi_radius_with, u bondi_radius_u, propagate bondi_radius_propagate,
    eval eval_bondi_radius, n 2, args (mass_msun, sound_speed)
}

// ---------------------------------------------------------------------------------------------------
// h. Bondi eigenvalue

/// Terms of the series of `ln(lambda)` in `x = 3 d / 2`: below this `d` the closed form loses digits.
const SERIES_BELOW: f64 = ratio(1, 100);
const SERIES_TERMS: i32 = 12;

/// `(lambda, d ln(lambda) / d gamma)`.
fn eigen(gamma: f64) -> Result<(f64, f64), Error> {
    let top = ratio(5, 3);
    if !(gamma.is_finite() && gamma >= 1.0 && gamma <= top) {
        return Err(Error::OutOfRange {
            argument: "adiabatic_index",
        });
    }
    if gamma >= top {
        return Ok((0.25, -INF));
    }
    let d = gamma - 1.0;
    let ln2 = log(2.0);
    if d < SERIES_BELOW {
        let x = 1.5 * d;
        // ln(lambda) = 3/2 - 2 ln 2 - 3/2 sum x^j / (j (j+1)); the derivative is -9/4 sum x^(j-1) / (j+1).
        let (mut s, mut ds, mut p) = (0.0, 0.0, 1.0);
        for j in 1..=SERIES_TERMS {
            let jf = f64::from(j);
            ds += p / (jf + 1.0);
            p *= x;
            s += p / (jf * (jf + 1.0));
        }
        return Ok((exp(1.5 - 2.0 * ln2 - 1.5 * s), -2.25 * ds));
    }
    let l = log1p(-1.5 * d);
    let ln_lambda = -2.0 * ln2 - (2.0 - 3.0 * d) * l / (2.0 * d);
    Ok((exp(ln_lambda), (3.0 * d + 2.0 * l) / (2.0 * d * d)))
}

/// The eigenvalue of the largest steady spherical inflow of a gas with pressure proportional to
/// density^gamma (derived): `ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d)` with `d = gamma - 1`.
/// At `gamma` 1 the limit is `e^(3/2) / 4` (a series is used near `d = 0`); at 5/3 it is 1/4.
///
/// Units: no unit. Range: `adiabatic_index` from 1 to 5/3, both ends included (the `f64` nearest to 5/3 is
/// accepted). Errors: `OutOfRange` for `adiabatic_index`. This function uses no setting.
///
/// ```
/// let l = ricemath_blackhole::accretion::bondi_eigenvalue(1.5).unwrap();
/// assert!((l - 0.5).abs() < 1e-14);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#bondi_eigenvalue`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn bondi_eigenvalue(adiabatic_index: f64) -> Result<f64, Error> {
    Ok(eigen(adiabatic_index)?.0)
}

/// `bondi_eigenvalue` with a standard deviation of the index. The derivative at 5/3 is not finite: the result
/// is `Unavailable` there when the standard deviation is above 0.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `bondi_eigenvalue` in value, units, range and errors; see its method and sources.
pub fn bondi_eigenvalue_u(
    adiabatic_index: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    bondi_eigenvalue_propagate(
        &[adiabatic_index.value()],
        &[adiabatic_index.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of `bondi_eigenvalue`: the value, its standard deviation and the exact gradient.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
///
/// # References
///
/// Same as `bondi_eigenvalue` in value, units, range and errors; see its method and sources.
pub fn bondi_eigenvalue_propagate(
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let (lambda, dln) = eigen(values[0])?;
    let top = ratio(5, 3);
    let grad = if values[0] >= top { -INF } else { lambda * dln };
    combine(
        lambda,
        [grad],
        values,
        std_devs,
        correlation,
        0.0,
        [("adiabatic_index", 1.0, top)],
    )
}

// ---------------------------------------------------------------------------------------------------
// i. Bondi accretion rate

fn eval_bondi_rate(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let (m, rho, cs, gamma) = (x[0], x[1], x[2], x[3]);
    positive(m, "mass_msun")?;
    positive(rho, "density")?;
    positive(cs, "sound_speed")?;
    let (lambda, dln) = eigen(gamma)?;
    let k = &s.constants;
    let gm = k.solar_mass_parameter.value() * m;
    let kg_s = 4.0 * PI * lambda * gm * gm * rho / (cs * cs * cs);
    let v = kg_s * k.julian_year.value() / k.solar_mass().value();
    Ok(Eval {
        value: v,
        grad: [2.0 * v / m, v / rho, -3.0 * v / cs, v * dln],
        svar: svar(
            v,
            &[
                (1.0, k.solar_mass_parameter),
                (1.0, k.gravitational_constant),
                (1.0, k.julian_year),
            ],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("density", 0.0, INF),
            ("sound_speed", 0.0, INF),
            ("adiabatic_index", 1.0, ratio(5, 3)),
        ],
    })
}

/// The Bondi accretion rate in solar masses for each Julian year (derived): `4 pi lambda (G M)^2 rho / c_s^3`
/// with `lambda` from [`bondi_eigenvalue`]. The density and the sound speed are the values far from the
/// hole. The derivative with respect to the index is not finite at 5/3.
///
/// Units: mass in solar masses, density in kg/m^3, sound speed in m/s; result in solar masses for each
/// year. Range: mass, density and sound speed above 0; index from 1 to 5/3. Errors: `OutOfRange`;
/// `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr(1.0e6, 1.0e-20, 1.0e5, 1.0).unwrap();
/// assert!(r > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#bondi_accretion_rate_msun_yr`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn bondi_accretion_rate_msun_yr(
    mass_msun: f64,
    density: f64,
    sound_speed: f64,
    adiabatic_index: f64,
) -> Result<f64, Error> {
    bondi_accretion_rate_msun_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        density,
        sound_speed,
        adiabatic_index,
    )
}

measured_forms! {
    plain bondi_accretion_rate_msun_yr, with bondi_accretion_rate_msun_yr_with, u bondi_accretion_rate_msun_yr_u, propagate bondi_accretion_rate_msun_yr_propagate,
    eval eval_bondi_rate, n 4, args (mass_msun, density, sound_speed, adiabatic_index)
}

// ---------------------------------------------------------------------------------------------------
// j. Bondi-Hoyle-Lyttleton

pub(crate) fn eval_bhl(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let (m, rho, cs, v) = (x[0], x[1], x[2], x[3]);
    positive(m, "mass_msun")?;
    positive(rho, "density")?;
    positive(cs, "sound_speed")?;
    not_negative(v, "relative_speed")?;
    let f = s.bondi_hoyle_factor.value();
    if !(f.is_finite() && f > 0.0 && f <= 4.0) {
        return Err(Error::OutOfRange {
            argument: "bondi_hoyle_factor",
        });
    }
    let k = &s.constants;
    let gm = k.solar_mass_parameter.value() * m;
    let w = cs * cs + v * v;
    let kg_s = f * PI * gm * gm * rho / (w * sqrt(w));
    let value = kg_s * k.julian_year.value() / k.solar_mass().value();
    Ok(Eval {
        value,
        grad: [
            2.0 * value / m,
            value / rho,
            -3.0 * value * cs / w,
            -3.0 * value * v / w,
        ],
        svar: svar(
            value,
            &[
                (1.0, k.solar_mass_parameter),
                (1.0, k.gravitational_constant),
                (1.0, k.julian_year),
                (1.0, s.bondi_hoyle_factor),
            ],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("density", 0.0, INF),
            ("sound_speed", 0.0, INF),
            ("relative_speed", 0.0, INF),
        ],
    })
}

/// The Bondi-Hoyle-Lyttleton rate in solar masses for each Julian year:
/// `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)` (record `edgar04_bhl_interpolation`). It has no
/// eigenvalue: it is an interpolation between the Bondi and the Hoyle-Lyttleton limits.
///
/// Units: mass in solar masses, density in kg/m^3, speeds in m/s; result in solar masses for each year.
/// Range: mass, density and sound speed above 0; `relative_speed` 0 or larger. Errors: `OutOfRange`
/// (also for the setting); `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr(1.0e6, 1.0e-20, 1.0e5, 0.0).unwrap();
/// assert!(r > 0.0);
/// ```
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
///
/// # References
///
/// Method: `docs/methods/accretion.md#bondi_hoyle_lyttleton_rate_msun_yr`.
/// - Edgar 2004, Eq. (31), p. 9 of the arXiv PDF; formula; read: direct.
pub fn bondi_hoyle_lyttleton_rate_msun_yr(
    mass_msun: f64,
    density: f64,
    sound_speed: f64,
    relative_speed: f64,
) -> Result<f64, Error> {
    bondi_hoyle_lyttleton_rate_msun_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        density,
        sound_speed,
        relative_speed,
    )
}

measured_forms! {
    plain bondi_hoyle_lyttleton_rate_msun_yr, with bondi_hoyle_lyttleton_rate_msun_yr_with, u bondi_hoyle_lyttleton_rate_msun_yr_u, propagate bondi_hoyle_lyttleton_rate_msun_yr_propagate,
    eval eval_bhl, n 4, args (mass_msun, density, sound_speed, relative_speed)
}

#[rustfmt::skip]
#[path = "generated/accretion.rs"]
mod forms;
pub use forms::*;
