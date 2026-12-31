//! Tidal disruption scalings of a star by a black hole: the tidal radius, the penetration factor, the Hills
//! mass, the energy spread of the debris, the fallback time and rate, and the Eddington ratio of the peak.
//!
//! `M` is the black hole; `m` and `R` are the star. The star arguments are `mass_msun`, `star_mass_msun`,
//! `star_radius_rsun`, in this order. All results are estimates of order unity. The structure of the star
//! is held by the settings `tidal_radius_structure_factor` (`eta`) and `debris_energy_spread_factor` (`k`);
//! the bound mass and the decay of the rate are held by `bound_debris_fraction` (`w`) and
//! `fallback_decay_index` (`n`). The functions b, f, g, h, i and j are derived from their definitions
//! (`read: none`, `locator: missing`); no fitted constant is written here.
//!
//! The functions f to j have no meaning when the black hole swallows the star whole (`M` above the Hills
//! mass): they do not compare `M` with it. Each function has the plain call, `_with`, `_u` and `_propagate`.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]

use crate::accretion::{Eval, finite, measured_forms, positive, unc};
use crate::kerr::{Limit, combine};
use crate::{
    Error, Measured, Propagated, Settings, Unavailable, Uncertain, UncertainError, Warning,
    WarningKind,
};
use core::f64::consts::PI;
use libm::{cbrt, log, pow, sqrt};

const INF: f64 = f64::INFINITY;

// ---------------------------------------------------------------------------------------------------
// settings and the power-law bookkeeping

fn eta_of(s: &Settings) -> Result<f64, Error> {
    let v = s.tidal_radius_structure_factor.value();
    if v.is_finite() && v > 0.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "tidal_radius_structure_factor",
        })
    }
}

fn x_of(s: &Settings) -> Result<f64, Error> {
    let v = s.hills_critical_radius_rg.value();
    if v.is_finite() && (1.0..=6.0).contains(&v) {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "hills_critical_radius_rg",
        })
    }
}

fn k_of(s: &Settings) -> Result<f64, Error> {
    let v = s.debris_energy_spread_factor.value();
    if v.is_finite() && v > 0.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "debris_energy_spread_factor",
        })
    }
}

fn w_of(s: &Settings) -> Result<f64, Error> {
    let v = s.bound_debris_fraction.value();
    if v.is_finite() && v > 0.0 && v <= 1.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "bound_debris_fraction",
        })
    }
}

fn n_of(s: &Settings) -> Result<f64, Error> {
    let v = s.fallback_decay_index.value();
    if v.is_finite() && v > 1.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "fallback_decay_index",
        })
    }
}

fn mu_of(s: &Settings) -> Result<f64, Error> {
    let v = s.electron_mean_molecular_weight.value();
    if v.is_finite() && (1.0..=2.5).contains(&v) {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "electron_mean_molecular_weight",
        })
    }
}

fn q_of(s: &Settings) -> Result<f64, Error> {
    let v = s.eddington_rate_efficiency.value();
    if v.is_finite() && v > 0.0 && v <= 1.0 {
        Ok(v)
    } else {
        Err(Error::OutOfRange {
            argument: "eddington_rate_efficiency",
        })
    }
}

/// Number of settings and constants in a power law.
const NF: usize = 13;
const ETA: usize = 0;
const K: usize = 1;
const W: usize = 2;
const X: usize = 3;
const MU: usize = 4;
const Q: usize = 5;
const GMS: usize = 6;
const RSUN: usize = 7;
const YR: usize = 8;
const C: usize = 9;
const MP: usize = 10;
const SIGT: usize = 11;
const G: usize = 12;

fn factor(s: &Settings, i: usize) -> Measured<f64> {
    let k = &s.constants;
    match i {
        ETA => s.tidal_radius_structure_factor,
        K => s.debris_energy_spread_factor,
        W => s.bound_debris_fraction,
        X => s.hills_critical_radius_rg,
        MU => s.electron_mean_molecular_weight,
        Q => s.eddington_rate_efficiency,
        GMS => k.solar_mass_parameter,
        RSUN => k.solar_radius,
        YR => k.julian_year,
        C => k.speed_of_light,
        MP => k.proton_mass,
        SIGT => k.thomson_cross_section,
        _ => k.gravitational_constant,
    }
}

/// A result that is a product of powers of the three star arguments, settings and constants.
#[derive(Clone, Copy)]
struct Pw {
    a: [f64; 3],
    f: [f64; NF],
}

impl Pw {
    fn new(a: [f64; 3], terms: &[(usize, f64)]) -> Pw {
        let mut f = [0.0; NF];
        for (i, p) in terms {
            if let Some(target) = f.get_mut(*i) {
                *target = *p;
            }
        }
        Pw { a, f }
    }

    /// `self * other^p`.
    fn mul(&self, other: &Pw, p: f64) -> Pw {
        let mut r = *self;
        for (target, source) in r.a.iter_mut().zip(other.a) {
            *target += p * source;
        }
        for (target, source) in r.f.iter_mut().zip(other.f) {
            *target += p * source;
        }
        r
    }
}

fn pw_tidal() -> Pw {
    Pw::new(
        [1.0 / 3.0, -1.0 / 3.0, 1.0],
        &[(ETA, 2.0 / 3.0), (RSUN, 1.0)],
    )
}

fn pw_spread() -> Pw {
    Pw::new(
        [1.0 / 3.0, 2.0 / 3.0, -1.0],
        &[(K, 1.0), (ETA, -4.0 / 3.0), (GMS, 1.0), (RSUN, -1.0)],
    )
}

fn pw_tfb() -> Pw {
    Pw::new(
        [0.5, -1.0, 1.5],
        &[(GMS, -0.5), (K, -1.5), (ETA, 2.0), (RSUN, 1.5), (YR, -1.0)],
    )
}

fn pw_peak() -> Pw {
    Pw::new(
        [-0.5, 2.0, -1.5],
        &[
            (W, 1.0),
            (GMS, 0.5),
            (K, 1.5),
            (ETA, -2.0),
            (RSUN, -1.5),
            (YR, 1.0),
        ],
    )
}

fn pw_ratio() -> Pw {
    let mut r = pw_peak();
    r.a[0] -= 1.0;
    for (i, p) in [
        (Q, 1.0),
        (SIGT, 1.0),
        (C, 1.0),
        (MP, -1.0),
        (MU, -1.0),
        (G, -1.0),
        (YR, -1.0),
    ] {
        if let Some(target) = r.f.get_mut(i) {
            *target += p;
        }
    }
    r
}

/// Value, exact gradient and the variance from the settings of a power-law result. `ex` holds the
/// exponent of each argument, `dn` the derivative of the logarithm of the value with respect to the
/// decay index.
fn fin<const N: usize>(
    s: &Settings,
    value: f64,
    xs: &[f64; N],
    ex: [f64; N],
    pw: &Pw,
    dn: f64,
    limits: [Limit; N],
) -> Eval<N> {
    let mut grad = [0.0; N];
    for ((target, exponent), x) in grad.iter_mut().zip(ex).zip(xs) {
        *target = value * exponent / x;
    }
    let mut sum = 0.0;
    for (i, power) in pw.f.iter().enumerate() {
        let m = factor(s, i);
        let t = power * m.std_dev() / m.value();
        sum += t * t;
    }
    let t = dn * s.fallback_decay_index.std_dev();
    sum += t * t;
    Eval {
        value,
        grad,
        svar: value * value * sum,
        limits,
    }
}

fn star(m: f64, sm: f64, sr: f64) -> Result<(), Error> {
    positive(m, "mass_msun")?;
    positive(sm, "star_mass_msun")?;
    positive(sr, "star_radius_rsun")
}

const LIM3: [Limit; 3] = [
    ("mass_msun", 0.0, INF),
    ("star_mass_msun", 0.0, INF),
    ("star_radius_rsun", 0.0, INF),
];

fn tidal(s: &Settings, m: f64, sm: f64, sr: f64) -> Result<f64, Error> {
    let eta = eta_of(s)?;
    Ok(sr * s.constants.solar_radius.value() * cbrt(eta * eta * m / sm))
}

fn spread(s: &Settings, m: f64, sm: f64, sr: f64) -> Result<f64, Error> {
    let k = k_of(s)?;
    let rt = tidal(s, m, sm, sr)?;
    let c = &s.constants;
    Ok(k * c.solar_mass_parameter.value() * m * sr * c.solar_radius.value() / (rt * rt))
}

fn tfb(s: &Settings, m: f64, sm: f64, sr: f64) -> Result<f64, Error> {
    let d2 = 2.0 * spread(s, m, sm, sr)?;
    let c = &s.constants;
    Ok(2.0 * PI * c.solar_mass_parameter.value() * m / (d2 * sqrt(d2)) / c.julian_year.value())
}

fn peak(s: &Settings, m: f64, sm: f64, sr: f64) -> Result<f64, Error> {
    let (n, w) = (n_of(s)?, w_of(s)?);
    Ok((n - 1.0) * w * sm / tfb(s, m, sm, sr)?)
}

fn ratio(s: &Settings, m: f64, sm: f64, sr: f64) -> Result<f64, Error> {
    let (mu, q) = (mu_of(s)?, q_of(s)?);
    let p = peak(s, m, sm, sr)?;
    let k = &s.constants;
    let c = k.speed_of_light.value();
    let l_edd = 4.0 * PI * k.solar_mass_parameter.value() * m * k.proton_mass.value() * c * mu
        / k.thomson_cross_section.value();
    let kg_s = l_edd / (q * c * c);
    let edd = kg_s * k.julian_year.value() / k.solar_mass().value();
    Ok(p / edd)
}

// ---------------------------------------------------------------------------------------------------
// a. tidal radius

fn eval_tidal(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let v = tidal(s, x[0], x[1], x[2])?;
    Ok(fin(s, v, x, pw_tidal().a, &pw_tidal(), 0.0, LIM3))
}

/// The tidal radius `r_t = R (eta^2 M / m)^(1/3)` in metres, `eta` the setting
/// `tidal_radius_structure_factor` (records `gezari21_tidal_radius_eta` and, for `eta = 1`,
/// `stone_metzger16_tidal_radius`). An estimate of order unity.
///
/// Units: masses in solar masses, radius in solar radii; result in metres. Range: each argument above 0.
/// Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::tde::tidal_radius(1.0e6, 1.0, 1.0).unwrap();
/// assert!(r > 6.0e10 && r < 8.0e10);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#tidal_radius`.
/// - Stone and Metzger 2015, Eq. (7), p. 3 of the arXiv PDF; formula; read: direct.
/// - Gezari 2021, missing; see-also; read: none.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn tidal_radius(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    tidal_radius_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain tidal_radius, with tidal_radius_with, u tidal_radius_u, propagate tidal_radius_propagate,
    eval eval_tidal, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// b. tidal radius in units of the gravitational radius

fn eval_tidal_rg(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let c = &s.constants;
    let cc = c.speed_of_light.value();
    let v = tidal(s, x[0], x[1], x[2])? * cc * cc / (c.solar_mass_parameter.value() * x[0]);
    let mut pw = pw_tidal();
    pw.a[0] -= 1.0;
    pw.f[C] += 2.0;
    pw.f[GMS] -= 1.0;
    Ok(fin(s, v, x, pw.a, &pw, 0.0, LIM3))
}

/// The tidal radius in units of the gravitational radius, `r_t c^2 / (G M)` (derived).
///
/// Units: as [`tidal_radius`]; result has no unit. Range: each argument above 0. Errors: `OutOfRange`
/// (also for a setting); `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::tde::tidal_radius_rg(1.0e6, 1.0, 1.0).unwrap();
/// assert!(r > 40.0 && r < 60.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#tidal_radius_rg`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn tidal_radius_rg(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    tidal_radius_rg_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain tidal_radius_rg, with tidal_radius_rg_with, u tidal_radius_rg_u, propagate tidal_radius_rg_propagate,
    eval eval_tidal_rg, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// c. penetration factor

fn eval_beta(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    star(x[0], x[1], x[2])?;
    positive(x[3], "pericentre_radius")?;
    let v = tidal(s, x[0], x[1], x[2])? / x[3];
    let pw = pw_tidal();
    Ok(fin(
        s,
        v,
        x,
        [pw.a[0], pw.a[1], pw.a[2], -1.0],
        &pw,
        0.0,
        [LIM3[0], LIM3[1], LIM3[2], ("pericentre_radius", 0.0, INF)],
    ))
}

/// The penetration factor `beta = r_t / r_p`, with the pericentre distance `r_p` in metres (record
/// `stone_metzger16_tidal_radius`). Some papers, for example the record `lodato09_fallback_rate`, use the
/// inverse ratio `r_p / r_t` for the same symbol.
///
/// Units: star arguments as [`tidal_radius`]; `pericentre_radius` in metres; result has no unit. Range:
/// each argument above 0. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let rt = ricemath_blackhole::tde::tidal_radius(1.0e6, 1.0, 1.0).unwrap();
/// let b = ricemath_blackhole::tde::penetration_factor(1.0e6, 1.0, 1.0, rt).unwrap();
/// assert!((b - 1.0).abs() < 1e-12);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#penetration_factor`.
/// - Stone and Metzger 2015, Eq. (7) and the text after it, p. 3 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn penetration_factor(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
    pericentre_radius: f64,
) -> Result<f64, Error> {
    penetration_factor_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
        pericentre_radius,
    )
}

measured_forms! {
    plain penetration_factor, with penetration_factor_with, u penetration_factor_u, propagate penetration_factor_propagate,
    eval eval_beta, n 4, args (mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)
}

// ---------------------------------------------------------------------------------------------------
// d. Hills mass

fn eval_hills(s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    positive(x[0], "star_mass_msun")?;
    positive(x[1], "star_radius_rsun")?;
    let (eta, xx) = (eta_of(s)?, x_of(s)?);
    let c = &s.constants;
    let cc = c.speed_of_light.value();
    let gms = c.solar_mass_parameter.value();
    let v = eta * pow(x[1] * c.solar_radius.value() * cc * cc / xx, 1.5) / (sqrt(gms * x[0]) * gms);
    let pw = Pw::new(
        [0.0, -0.5, 1.5],
        &[(ETA, 1.0), (X, -1.5), (RSUN, 1.5), (C, 3.0), (GMS, -1.5)],
    );
    let e = fin(
        s,
        v,
        &[1.0, x[0], x[1]],
        pw.a,
        &pw,
        0.0,
        [LIM3[0], LIM3[1], LIM3[2]],
    );
    Ok(Eval {
        value: e.value,
        grad: [e.grad[1], e.grad[2]],
        svar: e.svar,
        limits: [("star_mass_msun", 0.0, INF), ("star_radius_rsun", 0.0, INF)],
    })
}

/// The black hole mass at which `r_t = x G M / c^2` (`x` is the setting `hills_critical_radius_rg`), in
/// solar masses: `G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m)`. For `eta = 1` and `x = 2` this is the form of
/// record `stone_metzger16_hills_mass`. It is a Newtonian estimate with no spin.
///
/// Units: mass in solar masses, radius in solar radii; result in solar masses. Range: each argument above
/// 0. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let m = ricemath_blackhole::tde::hills_mass_msun(1.0, 1.0).unwrap();
/// assert!(m > 5.0e7 && m < 2.0e8);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#hills_mass_msun`.
/// - Stone and Metzger 2015, Section 2.2, text before footnote 2, p. 3 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn hills_mass_msun(star_mass_msun: f64, star_radius_rsun: f64) -> Result<f64, Error> {
    hills_mass_msun_with(&Settings::DEFAULT, star_mass_msun, star_radius_rsun)
}

measured_forms! {
    plain hills_mass_msun, with hills_mass_msun_with, u hills_mass_msun_u, propagate hills_mass_msun_propagate,
    eval eval_hills, n 2, args (star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// e. energy spread

fn eval_spread(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let v = spread(s, x[0], x[1], x[2])?;
    let pw = pw_spread();
    Ok(fin(s, v, x, pw.a, &pw, 0.0, LIM3))
}

/// The specific energy spread of the debris, `d_eps = k G M R / r_t^2` in J/kg, with `r_t` of
/// [`tidal_radius`] (records `stone_metzger16_energy_spread` and `stone13_energy_spread_frozen_tidal`).
/// It does not depend on the penetration factor. The factor `k` is of order 1 and depends on the structure
/// of the star and on the spin (setting `debris_energy_spread_factor`).
///
/// Units: as [`tidal_radius`]; result in J/kg. Range: each argument above 0. Errors: `OutOfRange` (also
/// for a setting); `NotFinite`.
///
/// ```
/// let e = ricemath_blackhole::tde::debris_energy_spread(1.0e6, 1.0, 1.0).unwrap();
/// assert!(e > 1.0e12 && e < 1.0e14);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#debris_energy_spread`.
/// - Stone and Metzger 2015, Eq. (22), p. 6 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn debris_energy_spread(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    debris_energy_spread_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain debris_energy_spread, with debris_energy_spread_with, u debris_energy_spread_u, propagate debris_energy_spread_propagate,
    eval eval_spread, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// f. fallback time

fn eval_tfb(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let v = tfb(s, x[0], x[1], x[2])?;
    let pw = pw_tfb();
    Ok(fin(s, v, x, pw.a, &pw, 0.0, LIM3))
}

/// The Kepler period of the most bound debris, `t_fb = 2 pi G M / (2 d_eps)^(3/2)`, in years (derived).
/// For `eta = 1` and `k = 1` it is `pi sqrt(M R^3 / (2 G)) / m`. Record `stone_metzger16_fallback_time`
/// gives the rounded form `3.5e6 s M6^(1/2) m^-1 R^(3/2)` for comparison; the record states an accuracy of
/// about a factor of 2. No meaning when the star is swallowed whole. An estimate of order unity.
///
/// Units: as [`tidal_radius`]; result in Julian years. Range: each argument above 0. Errors: `OutOfRange`
/// (also for a setting); `NotFinite`.
///
/// ```
/// let t = ricemath_blackhole::tde::fallback_time_yr(1.0e6, 1.0, 1.0).unwrap();
/// assert!(t > 0.1 && t < 0.12);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#fallback_time_yr`.
/// - Stone and Metzger 2015, missing; see-also; read: none.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn fallback_time_yr(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    fallback_time_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain fallback_time_yr, with fallback_time_yr_with, u fallback_time_yr_u, propagate fallback_time_yr_propagate,
    eval eval_tfb, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// g. peak fallback rate

fn eval_peak(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let v = peak(s, x[0], x[1], x[2])?;
    let pw = pw_peak();
    let dn = 1.0 / (s.fallback_decay_index.value() - 1.0);
    Ok(fin(s, v, x, pw.a, &pw, dn, LIM3))
}

/// The peak fallback rate `(n - 1) w m / t_fb` in solar masses for each year (derived), with `n` the
/// setting `fallback_decay_index` and `w` the setting `bound_debris_fraction`. It makes the integral of
/// the rate from `t_fb` to infinity equal to the bound mass `w m`. For `n = 5/3` and `w = 1/2` it is
/// `m / (3 t_fb)`. No meaning when the star is swallowed whole. An estimate of order unity.
///
/// Units: as [`tidal_radius`]; result in solar masses for each year. Range: each argument above 0.
/// Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::tde::peak_fallback_rate_msun_yr(1.0e6, 1.0, 1.0).unwrap();
/// assert!(r > 2.0 && r < 4.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#peak_fallback_rate_msun_yr`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn peak_fallback_rate_msun_yr(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    peak_fallback_rate_msun_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain peak_fallback_rate_msun_yr, with peak_fallback_rate_msun_yr_with, u peak_fallback_rate_msun_yr_u, propagate peak_fallback_rate_msun_yr_propagate,
    eval eval_peak, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// h. fallback rate

/// The rate; with `clamp` false a time before `t_fb` gives the formula, not 0 (for the seam rule).
fn eval_rate_in(s: &Settings, x: &[f64; 4], clamp: bool) -> Result<Eval<4>, Error> {
    positive(x[0], "time_yr")?;
    star(x[1], x[2], x[3])?;
    let n = n_of(s)?;
    let t_fb = tfb(s, x[1], x[2], x[3])?;
    let lim: [Limit; 4] = [("time_yr", t_fb, INF), LIM3[0], LIM3[1], LIM3[2]];
    let p = peak(s, x[1], x[2], x[3])?;
    if clamp && x[0] < t_fb {
        return Ok(Eval {
            value: 0.0,
            grad: [0.0; 4],
            svar: 0.0,
            limits: lim,
        });
    }
    let v = p * pow(x[0] / t_fb, -n);
    let pw = pw_peak().mul(&pw_tfb(), n);
    let dn = 1.0 / (n - 1.0) - log(x[0] / t_fb);
    let e = fin(s, v, x, [-n, pw.a[0], pw.a[1], pw.a[2]], &pw, dn, lim);
    Ok(e)
}

fn eval_rate(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    eval_rate_in(s, x, true)
}

/// The fallback rate in solar masses for each year at the time `t` from the disruption: the result of
/// [`peak_fallback_rate_msun_yr`] times `(t / t_fb)^(-n)`. For `n = 5/3` and `w = 1/2` it equals the
/// form of record `lodato09_fallback_rate` with `dM/dE = m / (2 d_eps)`. A time before `t_fb` gives 0: no
/// debris has come back. In the `_u` and `_propagate` forms `t = t_fb` is a seam: the rate jumps from 0
/// to the peak; within 2 standard deviations of it the result is `Unavailable`, except when the jump is
/// at most 1 % of the standard deviation (then `near_limit`). No meaning when the star is swallowed
/// whole. An estimate of order unity.
///
/// Units: `time_yr` in years, star arguments as [`tidal_radius`]; result in solar masses for each year.
/// Range: each argument above 0. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let t = ricemath_blackhole::tde::fallback_time_yr(1.0e6, 1.0, 1.0).unwrap();
/// let r = ricemath_blackhole::tde::fallback_rate_msun_yr(t, 1.0e6, 1.0, 1.0).unwrap();
/// let p = ricemath_blackhole::tde::peak_fallback_rate_msun_yr(1.0e6, 1.0, 1.0).unwrap();
/// assert!((r / p - 1.0).abs() < 1e-12);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#fallback_rate_msun_yr`.
/// - Lodato et al. 2009, Abstract and introduction, p. 1 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn fallback_rate_msun_yr(
    time_yr: f64,
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    fallback_rate_msun_yr_with(
        &Settings::DEFAULT,
        time_yr,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

/// `fallback_rate_msun_yr` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `fallback_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn fallback_rate_msun_yr_with(
    settings: &Settings,
    time_yr: f64,
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    finite(
        eval_rate(
            settings,
            &[time_yr, mass_msun, star_mass_msun, star_radius_rsun],
        )?
        .value,
    )
}

/// `fallback_rate_msun_yr` with one `Measured` for each input: the result and its standard deviation,
/// with the seam rule at `t = t_fb` (the time and `t_fb` are taken as independent; the standard deviation of
/// `t_fb` comes from the star arguments and the settings).
///
/// # References
///
/// Same as `fallback_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn fallback_rate_msun_yr_u(
    settings: &Settings,
    time_yr: Measured<f64>,
    mass_msun: Measured<f64>,
    star_mass_msun: Measured<f64>,
    star_radius_rsun: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    fallback_rate_msun_yr_propagate(
        settings,
        &[
            time_yr.value(),
            mass_msun.value(),
            star_mass_msun.value(),
            star_radius_rsun.value(),
        ],
        &[
            time_yr.std_dev(),
            mass_msun.std_dev(),
            star_mass_msun.std_dev(),
            star_radius_rsun.std_dev(),
        ],
        None,
    )
    .map(unc)
}

/// The low-level form of `fallback_rate_msun_yr`: values, standard deviations and an optional correlation
/// matrix; gives the exact gradient (0 before `t_fb`), with the seam rule at `t = t_fb`.
///
/// # References
///
/// Same as `fallback_rate_msun_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn fallback_rate_msun_yr_propagate(
    settings: &Settings,
    values: &[f64; 4],
    std_devs: &[f64; 4],
    correlation: Option<&[[f64; 4]; 4]>,
) -> Result<Propagated<f64, 4>, UncertainError> {
    let e = eval_rate(settings, values)?;
    finite(e.value)?;
    let mut out = combine(
        e.value,
        e.grad,
        values,
        std_devs,
        correlation,
        e.svar,
        e.limits,
    )?;
    let star_v = [values[1], values[2], values[3]];
    let tf = eval_tfb(settings, &star_v)?;
    let mut var = tf.svar + std_devs[0] * std_devs[0];
    for (derivative, sd) in tf.grad.iter().zip(std_devs.iter().skip(1)) {
        let g = derivative * sd;
        var += g * g;
    }
    let half = 2.0 * sqrt(var);
    if (values[0] - tf.value).abs() < half {
        let raw = eval_rate_in(settings, values, false)?;
        let alt = combine(
            raw.value,
            raw.grad,
            values,
            std_devs,
            correlation,
            raw.svar,
            raw.limits,
        )?;
        let jump = peak(settings, values[1], values[2], values[3])?;
        if jump > crate::exact::ratio(1, 100) * alt.output.std_dev {
            return Err(UncertainError::Unavailable(Unavailable {
                reason: "seam at the fallback time",
            }));
        }
        out.output = Uncertain {
            value: e.value,
            std_dev: alt.output.std_dev.max(out.output.std_dev),
            warning: Some(Warning {
                kind: WarningKind::NearLimit,
                input: "time_yr",
            }),
        };
    }
    Ok(out)
}

// ---------------------------------------------------------------------------------------------------
// i. Eddington ratio of the peak

fn eval_ratio(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let v = ratio(s, x[0], x[1], x[2])?;
    let pw = pw_ratio();
    let dn = 1.0 / (s.fallback_decay_index.value() - 1.0);
    Ok(fin(s, v, x, pw.a, &pw, dn, LIM3))
}

/// The peak fallback rate divided by the Eddington accretion rate `L_Edd / (q c^2)`, with
/// `L_Edd = 4 pi G M m_p c mu_e / sigma_T`, `mu_e` the setting `electron_mean_molecular_weight` and `q` the
/// setting `eddington_rate_efficiency` (derived). Record `stone_metzger16_peak_fallback_eddington` gives
/// the rounded form `133 (eta / 0.1) M6^(-3/2) m^2 R^(-3/2)`. No meaning when the star is swallowed
/// whole. An estimate of order unity.
///
/// Units: as [`tidal_radius`]; result has no unit. Range: each argument above 0. Errors: `OutOfRange`
/// (also for a setting); `NotFinite`.
///
/// ```
/// let r = ricemath_blackhole::tde::peak_fallback_eddington_ratio(1.0e6, 1.0, 1.0).unwrap();
/// assert!(r > 130.0 && r < 138.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#peak_fallback_eddington_ratio`.
/// - Stone and Metzger 2015, missing; see-also; read: none.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn peak_fallback_eddington_ratio(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    peak_fallback_eddington_ratio_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain peak_fallback_eddington_ratio, with peak_fallback_eddington_ratio_with, u peak_fallback_eddington_ratio_u, propagate peak_fallback_eddington_ratio_propagate,
    eval eval_ratio, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

// ---------------------------------------------------------------------------------------------------
// j. end of the super-Eddington phase

fn eval_tedd(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    star(x[0], x[1], x[2])?;
    let n = n_of(s)?;
    let r = ratio(s, x[0], x[1], x[2])?;
    if r < 1.0 {
        return Err(Error::OutOfRange {
            argument: "mass_msun",
        });
    }
    let v = tfb(s, x[0], x[1], x[2])? * pow(r, 1.0 / n);
    let pw = pw_tfb().mul(&pw_ratio(), 1.0 / n);
    let dn = 1.0 / (n * (n - 1.0)) - log(r) / (n * n);
    Ok(fin(s, v, x, pw.a, &pw, dn, LIM3))
}

/// The time from the disruption at which the fallback rate falls to the Eddington accretion rate:
/// `t_fb` times the result of [`peak_fallback_eddington_ratio`] to the power `1/n` (derived), in years.
/// Record `stone_metzger16_eddington_duration` is a rounded form of this time. No meaning when the star
/// is swallowed whole. An estimate of order unity.
///
/// Units: as [`tidal_radius`]; result in years. Range: each argument above 0, and the Eddington ratio of
/// the peak at least 1. Errors: `OutOfRange` (also for a setting; `mass_msun` when the ratio is below 1);
/// `NotFinite`.
///
/// ```
/// let t = ricemath_blackhole::tde::super_eddington_end_time_yr(1.0e6, 1.0, 1.0).unwrap();
/// assert!(t > 1.5 && t < 3.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/tde.md#super_eddington_end_time_yr`.
/// - Stone and Metzger 2015, missing; see-also; read: none.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn super_eddington_end_time_yr(
    mass_msun: f64,
    star_mass_msun: f64,
    star_radius_rsun: f64,
) -> Result<f64, Error> {
    super_eddington_end_time_yr_with(
        &Settings::DEFAULT,
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
    )
}

measured_forms! {
    plain super_eddington_end_time_yr, with super_eddington_end_time_yr_with, u super_eddington_end_time_yr_u, propagate super_eddington_end_time_yr_propagate,
    eval eval_tedd, n 3, args (mass_msun, star_mass_msun, star_radius_rsun)
}

#[rustfmt::skip]
#[path = "generated/tde.rs"]
mod forms;
pub use forms::*;
