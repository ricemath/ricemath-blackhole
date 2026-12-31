//! Subgrid rules of simulations: the accretion rate of a black hole with a cap, and the limit of a rotating
//! flow, and the functions that use a calibration set: the density boost, the thermal feedback power and the
//! growth rate (sets `density_boost` and `thermal_feedback` of the settings).
//!
//! The change from one branch of a `min` to the other is a seam (`spec/uncertainty.md`, section 3): the
//! `_u` and `_propagate` forms give the larger standard deviation of the two branches and a `near_limit`
//! warning when the nominal point is within 2 standard deviations of the seam.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]

use crate::accretion::{Eval, eval_bhl, eval_mdot_edd, finite, positive};
use crate::kerr::combine;
use crate::{
    Error, Measured, Propagated, Settings, Uncertain, UncertainError, Warning, WarningKind,
};

const INF: f64 = f64::INFINITY;

/// The smaller of two branches, with the seam rule. `name` is the input named in the warning.
fn min_seam<const N: usize>(
    a: &Eval<N>,
    b: &Eval<N>,
    values: &[f64; N],
    std_devs: &[f64; N],
    correlation: Option<&[[f64; N]; N]>,
    name: &'static str,
) -> Result<Propagated<f64, N>, UncertainError> {
    seam(a, b, values, std_devs, correlation, name, false)
}

/// The smaller (`take_max` false) or the larger (`take_max` true) of two branches, with the seam rule.
fn seam<const N: usize>(
    a: &Eval<N>,
    b: &Eval<N>,
    values: &[f64; N],
    std_devs: &[f64; N],
    correlation: Option<&[[f64; N]; N]>,
    name: &'static str,
    take_max: bool,
) -> Result<Propagated<f64, N>, UncertainError> {
    finite(a.value)?;
    finite(b.value)?;
    let pa = combine(
        a.value,
        a.grad,
        values,
        std_devs,
        correlation,
        a.svar,
        a.limits,
    )?;
    let pb = combine(
        b.value,
        b.grad,
        values,
        std_devs,
        correlation,
        b.svar,
        b.limits,
    )?;
    let mut gd = [0.0; N];
    for ((g, left), right) in gd.iter_mut().zip(a.grad).zip(b.grad) {
        *g = left - right;
    }
    let pd = combine(
        a.value - b.value,
        gd,
        values,
        std_devs,
        correlation,
        0.0,
        a.limits,
    )?;
    let near = (a.value - b.value).abs() <= 2.0 * pd.output.std_dev;
    let a_is_min = if take_max {
        a.value >= b.value
    } else {
        a.value <= b.value
    };
    let (mut lo, other) = if a_is_min { (pa, pb) } else { (pb, pa) };
    if near {
        if other.output.std_dev > lo.output.std_dev {
            lo.output.std_dev = other.output.std_dev;
            lo.gradient = other.gradient;
        }
        lo.output.warning = Some(Warning {
            kind: WarningKind::NearLimit,
            input: name,
        });
    }
    Ok(lo)
}

fn unc<const N: usize>(p: Propagated<f64, N>) -> Uncertain<f64> {
    p.output
}

// ---------------------------------------------------------------------------------------------------
// e. capped Bondi rate

fn eval_capped(s: &Settings, x: &[f64; 5]) -> Result<(Eval<5>, Eval<5>), Error> {
    let boost = x[4];
    positive(boost, "boost_factor")?;
    let h = eval_bhl(s, &[x[0], x[1], x[2], x[3]])?;
    let e = eval_mdot_edd(s, [x[0]])?;
    let limits = [
        h.limits[0],
        h.limits[1],
        h.limits[2],
        h.limits[3],
        ("boost_factor", 0.0, INF),
    ];
    let a = Eval {
        value: boost * h.value,
        grad: [
            boost * h.grad[0],
            boost * h.grad[1],
            boost * h.grad[2],
            boost * h.grad[3],
            h.value,
        ],
        svar: boost * boost * h.svar,
        limits,
    };
    let b = Eval {
        value: e.value,
        grad: [e.grad[0], 0.0, 0.0, 0.0, 0.0],
        svar: e.svar,
        limits,
    };
    Ok((a, b))
}

/// The accretion rate of a black hole with the Eddington cap: the smaller of `boost_factor` times
/// [`crate::accretion::bondi_hoyle_lyttleton_rate_msun_yr`] (record `bs09_accretion`, default
/// `bondi_hoyle_factor`) and [`crate::accretion::eddington_accretion_rate_msun_yr`] (derived cap, setting
/// `eddington_rate_efficiency`). The boost is an argument: pass a density boost, a constant or 1.
///
/// Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
/// Range: each argument above 0 except `relative_speed` (0 or larger). Errors: `OutOfRange`; `NotFinite`.
/// The change to the cap is a seam; use the `_u` form to see the warning.
///
/// ```
/// let r = ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr(1.0e6, 1.0e-20, 1.0e5, 0.0, 1.0).unwrap();
/// assert!(r > 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/subgrid.md#capped_bondi_rate_msun_yr`.
/// - Booth and Schaye 2009, Eq. (1), p. 4, and Eq. (5) with the sentence before it, p. 6 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn capped_bondi_rate_msun_yr(
    mass_msun: f64,
    density: f64,
    sound_speed: f64,
    relative_speed: f64,
    boost_factor: f64,
) -> Result<f64, Error> {
    capped_bondi_rate_msun_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        density,
        sound_speed,
        relative_speed,
        boost_factor,
    )
}

/// [`capped_bondi_rate_msun_yr`] with the settings of the caller.
///
/// # References
///
/// Same as `capped_bondi_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn capped_bondi_rate_msun_yr_with(
    settings: &Settings,
    mass_msun: f64,
    density: f64,
    sound_speed: f64,
    relative_speed: f64,
    boost_factor: f64,
) -> Result<f64, Error> {
    let (a, b) = eval_capped(
        settings,
        &[
            mass_msun,
            density,
            sound_speed,
            relative_speed,
            boost_factor,
        ],
    )?;
    finite(a.value.min(b.value))
}

/// [`capped_bondi_rate_msun_yr`] with one `Measured` for each input: the result and its standard
/// deviation, with the seam rule at the cap.
///
/// # References
///
/// Same as `capped_bondi_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn capped_bondi_rate_msun_yr_u(
    settings: &Settings,
    mass_msun: Measured<f64>,
    density: Measured<f64>,
    sound_speed: Measured<f64>,
    relative_speed: Measured<f64>,
    boost_factor: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    let m = [
        mass_msun,
        density,
        sound_speed,
        relative_speed,
        boost_factor,
    ];
    capped_bondi_rate_msun_yr_propagate(
        settings,
        &m.map(|v| v.value()),
        &m.map(|v| v.std_dev()),
        None,
    )
    .map(unc)
}

/// The low-level form of [`capped_bondi_rate_msun_yr`]: values, standard deviations, an optional
/// correlation matrix and the exact gradient of the branch that is the result.
///
/// # References
///
/// Same as `capped_bondi_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn capped_bondi_rate_msun_yr_propagate(
    settings: &Settings,
    values: &[f64; 5],
    std_devs: &[f64; 5],
    correlation: Option<&[[f64; 5]; 5]>,
) -> Result<Propagated<f64, 5>, UncertainError> {
    let (a, b) = eval_capped(settings, values)?;
    min_seam(&a, &b, values, std_devs, correlation, "cap")
}

// ---------------------------------------------------------------------------------------------------
// f. rotation-limited factor

fn eval_rotation(x: &[f64; 3]) -> Result<(Eval<3>, Eval<3>), Error> {
    let (cs, v, c) = (x[0], x[1], x[2]);
    positive(cs, "sound_speed")?;
    positive(v, "rotation_speed")?;
    positive(c, "viscosity_parameter")?;
    let r = cs / v;
    let value = r * r * r / c;
    let limits = [
        ("sound_speed", 0.0, INF),
        ("rotation_speed", 0.0, INF),
        ("viscosity_parameter", 0.0, INF),
    ];
    Ok((
        Eval {
            value,
            grad: [3.0 * value / cs, -3.0 * value / v, -value / c],
            svar: 0.0,
            limits,
        },
        Eval {
            value: 1.0,
            grad: [0.0; 3],
            svar: 0.0,
            limits,
        },
    ))
}

/// The factor `min(1, (c_s / V_phi)^3 / C_visc)` on a Bondi rate (record `eagle_accretion`; derived,
/// `read: none`, `locator: missing`). `C_visc` has no default: the record `eagle_parameters` lists the
/// values of three simulations. The change to 1 is a seam.
///
/// Units: speeds in m/s (any one unit for both); the result has no unit. Range: each argument above 0.
/// Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let f = ricemath_blackhole::subgrid::rotation_limited_accretion_factor(1.0e6, 1.0e3, 1.0).unwrap();
/// assert_eq!(f, 1.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/subgrid.md#rotation_limited_accretion_factor`.
/// - Schaye et al. 2014, Section 4.6.2, Eq. (9), p. 15 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn rotation_limited_accretion_factor(
    sound_speed: f64,
    rotation_speed: f64,
    viscosity_parameter: f64,
) -> Result<f64, Error> {
    let (a, b) = eval_rotation(&[sound_speed, rotation_speed, viscosity_parameter])?;
    finite(a.value.min(b.value))
}

/// [`rotation_limited_accretion_factor`] with one `Measured` for each input, with the seam rule at 1.
///
/// # References
///
/// Same as `rotation_limited_accretion_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn rotation_limited_accretion_factor_u(
    sound_speed: Measured<f64>,
    rotation_speed: Measured<f64>,
    viscosity_parameter: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    let m = [sound_speed, rotation_speed, viscosity_parameter];
    rotation_limited_accretion_factor_propagate(
        &m.map(|v| v.value()),
        &m.map(|v| v.std_dev()),
        None,
    )
    .map(unc)
}

/// The low-level form of [`rotation_limited_accretion_factor`]: values, standard deviations, an optional
/// correlation matrix and the exact gradient.
///
/// # References
///
/// Same as `rotation_limited_accretion_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn rotation_limited_accretion_factor_propagate(
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let (a, b) = eval_rotation(values)?;
    min_seam(&a, &b, values, std_devs, correlation, "seam")
}

// ---------------------------------------------------------------------------------------------------
// d. density boost

fn eval_boost(
    s: &Settings,
    x: impl core::borrow::Borrow<[f64; 1]>,
) -> Result<(Eval<1>, Eval<1>), Error> {
    let x = x.borrow();
    let n = x[0];
    positive(n, "hydrogen_density_cm3")?;
    let set = &s.density_boost;
    let (ns, p) = (set.threshold_density_cm3, set.slope);
    if !(ns.value().is_finite() && ns.value() > 0.0 && p.value().is_finite() && p.value() >= 0.0) {
        return Err(Error::OutOfRange {
            argument: "density_boost",
        });
    }
    let r = n / ns.value();
    let value = libm::pow(r, p.value());
    let (sn, sp) = (ns.std_dev(), p.std_dev());
    let (dn, dp) = (-p.value() * value / ns.value(), value * libm::log(r));
    let limits = [("hydrogen_density_cm3", 0.0, INF)];
    Ok((
        Eval {
            value,
            grad: [p.value() * value / n],
            svar: dn * dn * sn * sn + dp * dp * sp * sp,
            limits,
        },
        Eval {
            value: 1.0,
            grad: [0.0],
            svar: 0.0,
            limits,
        },
    ))
}

/// The boost factor of the accretion rate: 1 below the threshold density `n*`, else `(n / n*)^slope`
/// (records `bs09_boost`, `dubois12_boost`), with the set `density_boost` (default `bs09_boost`, a choice
/// of the library). The value is continuous at `n*`; its derivative is not (a seam).
///
/// Units: hydrogen atoms for each cm^3; the result has no unit. Range: density above 0. Errors:
/// `OutOfRange` (also for the set); `NotFinite`. Use the `_u` form to see the seam warning.
///
/// ```
/// let b = ricemath_blackhole::subgrid::density_boost_factor(1.0).unwrap();
/// assert!((b - 100.0).abs() < 1e-9);
/// assert_eq!(ricemath_blackhole::subgrid::density_boost_factor(0.05).unwrap(), 1.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/subgrid.md#density_boost_factor`.
/// - Booth and Schaye 2009, Eq. 4; formula; read: direct.
/// - Dubois et al. 2012, Section 2.1.2; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn density_boost_factor(hydrogen_density_cm3: f64) -> Result<f64, Error> {
    density_boost_factor_with(&Settings::DEFAULT, hydrogen_density_cm3)
}

/// [`density_boost_factor`] with the settings of the caller.
///
/// # References
///
/// Same as `density_boost_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn density_boost_factor_with(
    settings: &Settings,
    hydrogen_density_cm3: f64,
) -> Result<f64, Error> {
    let (a, b) = eval_boost(settings, [hydrogen_density_cm3])?;
    finite(a.value.max(b.value))
}

/// [`density_boost_factor`] with one `Measured` for the density: the result and its standard deviation,
/// with the seam rule at the threshold.
///
/// # References
///
/// Same as `density_boost_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn density_boost_factor_u(
    settings: &Settings,
    hydrogen_density_cm3: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    density_boost_factor_propagate(
        settings,
        &[hydrogen_density_cm3.value()],
        &[hydrogen_density_cm3.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of [`density_boost_factor`]: value, standard deviation, an optional correlation
/// matrix and the exact gradient of the branch that is the result.
///
/// # References
///
/// Same as `density_boost_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn density_boost_factor_propagate(
    settings: &Settings,
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let (a, b) = eval_boost(settings, *values)?;
    seam(&a, &b, values, std_devs, correlation, "seam", true)
}

// ---------------------------------------------------------------------------------------------------
// g, h. thermal feedback

const ERG_PER_W: f64 = 1.0e7;

fn feedback_efficiencies(s: &Settings) -> Result<(Measured<f64>, Measured<f64>), Error> {
    let set = &s.thermal_feedback;
    let (er, ef) = (set.radiative_efficiency, set.coupling_efficiency);
    let ok = er.value().is_finite()
        && er.value() > 0.0
        && er.value() < 1.0
        && ef.value().is_finite()
        && ef.value() > 0.0
        && ef.value() <= 1.0;
    if ok {
        Ok((er, ef))
    } else {
        Err(Error::OutOfRange {
            argument: "thermal_feedback",
        })
    }
}

fn eval_feedback_power(
    s: &Settings,
    x: impl core::borrow::Borrow<[f64; 1]>,
) -> Result<Eval<1>, Error> {
    let x = x.borrow();
    let mdot = x[0];
    crate::accretion::not_negative(mdot, "accretion_rate_msun_yr")?;
    let (er, ef) = feedback_efficiencies(s)?;
    let k = &s.constants;
    let c = k.speed_of_light.value();
    // Msun/yr -> kg/s with M_sun = GM_sun / G; W -> erg/s.
    let unit =
        k.solar_mass_parameter.value() / k.gravitational_constant.value() / k.julian_year.value();
    let slope = ef.value() * er.value() * c * c * unit * ERG_PER_W;
    let rel = |p: f64, m: Measured<f64>| p * m.std_dev() / m.value();
    let terms = [
        rel(1.0, ef),
        rel(1.0, er),
        rel(2.0, k.speed_of_light),
        rel(1.0, k.solar_mass_parameter),
        rel(-1.0, k.gravitational_constant),
        rel(-1.0, k.julian_year),
    ];
    let sum: f64 = terms.iter().map(|a| a * a).sum();
    let value = slope * mdot;
    Ok(Eval {
        value,
        grad: [slope],
        svar: value * value * sum,
        limits: [("accretion_rate_msun_yr", 0.0, INF)],
    })
}

fn eval_growth(s: &Settings, x: impl core::borrow::Borrow<[f64; 1]>) -> Result<Eval<1>, Error> {
    let x = x.borrow();
    let mdot = x[0];
    crate::accretion::not_negative(mdot, "accretion_rate_msun_yr")?;
    let (er, _) = feedback_efficiencies(s)?;
    let sd = mdot * er.std_dev();
    Ok(Eval {
        value: (1.0 - er.value()) * mdot,
        grad: [1.0 - er.value()],
        svar: sd * sd,
        limits: [("accretion_rate_msun_yr", 0.0, INF)],
    })
}

/// The thermal feedback power `eps_f eps_r Mdot c^2` in erg/s (records `bs09_feedback`, `sdh05_feedback`),
/// with the set `thermal_feedback` (default `bs09_feedback`, a choice of the library). `Mdot` is the rate at
/// which gas flows to the hole, before the radiated part is taken off.
///
/// Units: solar masses for each year; result in erg/s. Range: rate 0 or larger. Errors: `OutOfRange`
/// (also for the set); `NotFinite`.
///
/// ```
/// let p = ricemath_blackhole::subgrid::thermal_feedback_power_erg_s(1.0).unwrap();
/// assert!(p > 8.0e44 && p < 9.0e44);
/// ```
///
/// # References
///
/// Method: `docs/methods/subgrid.md#thermal_feedback_power_erg_s`.
/// - Booth and Schaye 2009, Eq. 6; formula; read: direct.
/// - Springel et al. 2005, Eq. 34; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn thermal_feedback_power_erg_s(accretion_rate_msun_yr: f64) -> Result<f64, Error> {
    thermal_feedback_power_erg_s_with(&Settings::DEFAULT, accretion_rate_msun_yr)
}

crate::accretion::measured_forms! {
    plain thermal_feedback_power_erg_s, with thermal_feedback_power_erg_s_with, u thermal_feedback_power_erg_s_u, propagate thermal_feedback_power_erg_s_propagate,
    eval eval_feedback_power, n 1, args (accretion_rate_msun_yr)
}

/// The growth rate of the hole `(1 - eps_r) Mdot` in solar masses for each year (record `bs09_accretion`,
/// its growth rule), with `eps_r` of the set `thermal_feedback`.
///
/// Units: solar masses for each year. Range: rate 0 or larger. Errors: `OutOfRange` (also for the set);
/// `NotFinite`.
///
/// ```
/// let g = ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr(2.0).unwrap();
/// assert!((g - 1.8).abs() < 1e-12);
/// ```
///
/// # References
///
/// Method: `docs/methods/subgrid.md#black_hole_growth_rate_msun_yr`.
/// - Booth and Schaye 2009, Eq. 1 and growth rule; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn black_hole_growth_rate_msun_yr(accretion_rate_msun_yr: f64) -> Result<f64, Error> {
    black_hole_growth_rate_msun_yr_with(&Settings::DEFAULT, accretion_rate_msun_yr)
}

crate::accretion::measured_forms! {
    plain black_hole_growth_rate_msun_yr, with black_hole_growth_rate_msun_yr_with, u black_hole_growth_rate_msun_yr_u, propagate black_hole_growth_rate_msun_yr_propagate,
    eval eval_growth, n 1, args (accretion_rate_msun_yr)
}

#[rustfmt::skip]
#[path = "generated/subgrid.rs"]
mod forms;
pub use forms::*;
