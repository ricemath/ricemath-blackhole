//! Post-Newtonian terms of orbits near a black hole: Kepler's equation, the position of a star on the sky,
//! its radial velocity, the advance of the pericentre, the gravitational redshift and the Roemer and Shapiro
//! delays. All functions are derived from their definitions (`read: none`, `locator: missing`).
//!
//! The star is a light body on a Kepler orbit around a black hole at rest with mass `M`. `G M` is
//! `constants.solar_mass_parameter` times `mass_msun`; lengths in au use `constants.astronomical_unit`.
//! The functions use no setting of their own.
//!
//! # Orbit elements
//!
//! - `a`: semi-major axis of the orbit of the star relative to the black hole; `e`: eccentricity.
//! - The line of sight coordinate `z` is positive away from the observer. The ascending node is the node
//!   where the star moves away from the observer.
//! - `node` (capital omega): position angle of the ascending node on the sky, from north through east.
//! - `w`: argument of the pericentre of the star, from the ascending node in the direction of the motion.
//! - `i`: inclination, 0 to pi. For `i` below pi/2 the position angle of the star increases with time.
//! - `E`: eccentric anomaly; `f`: true anomaly; `r = a (1 - e cos E)`.
//! - With `u = w + f`: `north = r (cos(node) cos u - sin(node) sin u cos i)`,
//!   `east = r (sin(node) cos u + cos(node) sin u cos i)`, `z = r sin i sin u`.
//!
//! Some papers define the node or the sign of `z` in the other way. A user must compare the definitions
//! before the values of one source are used with this module.
//!
//! Ranges: mass and semi-major axis above 0; `0 <= e < 1`; inclination from 0 to pi; each other angle is any
//! finite number. Each function has `name`, `name_u` and `name_propagate`, and `name_with` when it uses a
//! constant of the settings.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]

use crate::accretion::{Eval, finite, measured_forms, positive, svar, unc};
use crate::binary::forms_plain;
use crate::kerr::{Limit, combine};
use crate::{Error, Measured, Propagated, Settings, Uncertain, UncertainError};
use core::f64::consts::PI;
use libm::{atan, cos, fabs, log, round, sin, sqrt};

const INF: f64 = f64::INFINITY;

fn eccentricity(e: f64) -> Result<(), Error> {
    if e.is_finite() && (0.0..1.0).contains(&e) {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "eccentricity",
        })
    }
}

fn inclination(i: f64) -> Result<(), Error> {
    if i.is_finite() && (0.0..=PI).contains(&i) {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "inclination_rad",
        })
    }
}

fn angle(v: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

/// `1 - e cos E` without cancellation for small `E` and `e` near 1.
fn q_of(e: f64, ea: f64) -> f64 {
    let s = sin(0.5 * ea);
    (1.0 - e) + 2.0 * e * s * s
}

/// `x - sin x`, with its series for small `|x|`.
fn x_minus_sin(x: f64) -> f64 {
    if fabs(x) < 1.0 {
        let x2 = x * x;
        let mut term = x * x2 / 6.0;
        let mut sum = 0.0;
        for k in 1..=14_u32 {
            sum += term;
            let kk = f64::from(2 * k);
            term *= -x2 / ((kk + 2.0) * (kk + 3.0));
        }
        sum
    } else {
        x - sin(x)
    }
}

/// `E - e sin E` as `(1 - e) E + e (E - sin E)`.
fn kepler_lhs(e: f64, ea: f64) -> f64 {
    (1.0 - e) * ea + e * x_minus_sin(ea)
}

/// Solves Kepler's equation for a mean anomaly `x` in `(0, pi)`.
fn newton(x: f64, e: f64) -> Result<f64, Error> {
    let mut lo = x;
    let mut hi = (x + e).min(PI);
    let mut ea = hi;
    for _ in 0..100 {
        let g = kepler_lhs(e, ea) - x;
        if g > 0.0 {
            hi = ea;
        } else if g < 0.0 {
            lo = ea;
        } else {
            return Ok(ea);
        }
        if fabs(g) <= 8.0 * f64::EPSILON * x {
            return Ok(ea);
        }
        let mut next = ea - g / q_of(e, ea);
        if !(next > lo && next < hi) {
            next = f64::midpoint(lo, hi);
        }
        if fabs(next - ea) <= f64::EPSILON * fabs(next) {
            return Ok(next);
        }
        let mid = f64::midpoint(lo, hi);
        if mid <= lo || mid >= hi {
            return Ok(next);
        }
        ea = next;
    }
    Err(Error::NotFinite {
        argument: "eccentric_anomaly_rad",
    })
}

fn solve_kepler(m: f64, e: f64) -> Result<f64, Error> {
    angle(m, "mean_anomaly_rad")?;
    eccentricity(e)?;
    let two_pi = 2.0 * PI;
    let n = round(m / two_pi);
    let r = m - n * two_pi;
    let (neg, x) = if r < 0.0 { (true, -r) } else { (false, r) };
    let sol = if x == 0.0 {
        0.0
    } else if x >= PI {
        PI
    } else {
        newton(x, e)?
    };
    Ok(if neg { -sol } else { sol } + n * two_pi)
}

/// The true anomaly and its partial derivatives with respect to `E` and `e`.
fn true_anomaly_parts(e: f64, ea: f64) -> (f64, f64, f64) {
    let s = sqrt((1.0 - e) * (1.0 + e));
    let b = e / (1.0 + s);
    let (se, ce) = (sin(ea), cos(ea));
    let f = ea + 2.0 * atan(b * se / (1.0 - b * ce));
    let q = q_of(e, ea);
    (f, s / q, se / (q * s))
}

// ---------------------------------------------------------------------------------------------------
// a. orbital period

fn eval_period(s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    positive(x[0], "mass_msun")?;
    positive(x[1], "semi_major_axis_au")?;
    let k = &s.constants;
    let (gms, au, yr) = (
        k.solar_mass_parameter.value(),
        k.astronomical_unit.value(),
        k.julian_year.value(),
    );
    let a_m = x[1] * au;
    let value = 2.0 * PI * sqrt(a_m * a_m * a_m / (gms * x[0])) / yr;
    let half = crate::exact::ratio(1, 2);
    Ok(Eval {
        value,
        grad: [-half * value / x[0], 3.0 * half * value / x[1]],
        svar: svar(
            value,
            &[
                (-half, k.solar_mass_parameter),
                (3.0 * half, k.astronomical_unit),
                (-1.0, k.julian_year),
            ],
        ),
        limits: [("mass_msun", 0.0, INF), ("semi_major_axis_au", 0.0, INF)],
    })
}

/// The period `2 pi sqrt(a^3 / (G M))` in Julian years (derived; the orbit elements are in the module
/// documentation). `M` is the sum of the two masses when the second body is not light.
///
/// Units: mass in solar masses, `a` in au; result in years. Range: both above 0. Errors: `OutOfRange`;
/// `NotFinite`.
///
/// ```
/// let p = ricemath_blackhole::orbit::orbital_period_yr(1.0, 1.0).unwrap();
/// assert!(p > 1.0000 && p < 1.0001);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#orbital_period_yr`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn orbital_period_yr(mass_msun: f64, semi_major_axis_au: f64) -> Result<f64, Error> {
    orbital_period_yr_with(&Settings::DEFAULT, mass_msun, semi_major_axis_au)
}

measured_forms! {
    plain orbital_period_yr, with orbital_period_yr_with, u orbital_period_yr_u,
    propagate orbital_period_yr_propagate,
    eval eval_period, n 2, args (mass_msun, semi_major_axis_au)
}

// ---------------------------------------------------------------------------------------------------
// b. eccentric anomaly

fn eval_kepler(_s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    let ea = solve_kepler(x[0], x[1])?;
    let q = q_of(x[1], ea);
    Ok(Eval {
        value: ea,
        grad: [1.0 / q, sin(ea) / q],
        svar: 0.0,
        limits: [("mean_anomaly_rad", -INF, INF), ("eccentricity", 0.0, 1.0)],
    })
}

/// The solution `E` of Kepler's equation `E - e sin E = m` (derived; `m` is the mean anomaly).
///
/// The nearest multiple of 2 pi is removed from `m`, the equation is solved for `|m|` in 0 to pi with
/// Newton steps inside the bracket `m` to `min(m + e, pi)` (the midpoint when a step leaves it), and the
/// sign and the multiple are put back, so `E - m` is periodic in `m`. The left side is computed as
/// `(1 - e) E + e (E - sin E)` with a series for small `E`, so it stays exact for `e` near 1. The loop stops
/// when `|E - e sin E - m| <= 8 eps m`, when the step is at most `eps E`, or when the bracket holds no
/// further `f64`. Derivatives: `dE/dm = 1 / (1 - e cos E)`, `dE/de = sin E / (1 - e cos E)`.
///
/// Units: radians. Range: `m` finite, `0 <= e < 1`. Errors: `OutOfRange`; `NotFinite` when 100 steps do
/// not converge (this does not occur in the tests).
///
/// ```
/// let ea = ricemath_blackhole::orbit::eccentric_anomaly_rad(1.0, 0.0).unwrap();
/// assert_eq!(ea, 1.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#eccentric_anomaly_rad`.
/// Kind: definition; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn eccentric_anomaly_rad(mean_anomaly_rad: f64, eccentricity: f64) -> Result<f64, Error> {
    solve_kepler(mean_anomaly_rad, eccentricity)
}

forms_plain! {
    plain eccentric_anomaly_rad, u eccentric_anomaly_rad_u, propagate eccentric_anomaly_rad_propagate,
    eval eval_kepler, n 2, args (mean_anomaly_rad, eccentricity)
}

// ---------------------------------------------------------------------------------------------------
// c. true anomaly

fn eval_true(_s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    angle(x[0], "eccentric_anomaly_rad")?;
    eccentricity(x[1])?;
    let (f, d_ea, d_e) = true_anomaly_parts(x[1], x[0]);
    Ok(Eval {
        value: f,
        grad: [d_ea, d_e],
        svar: 0.0,
        limits: [
            ("eccentric_anomaly_rad", -INF, INF),
            ("eccentricity", 0.0, 1.0),
        ],
    })
}

/// The true anomaly `f = E + 2 atan(b sin E / (1 - b cos E))` with `b = e / (1 + sqrt(1 - e^2))` (derived).
/// The result is in the same turn as `E`. Then `r = a (1 - e^2) / (1 + e cos f)`.
///
/// Units: radians. Range: `E` finite, `0 <= e < 1`. Errors: `OutOfRange`.
///
/// ```
/// let f = ricemath_blackhole::orbit::true_anomaly_rad(0.7, 0.0).unwrap();
/// assert_eq!(f, 0.7);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#true_anomaly_rad`.
/// - Stairs 2003, Eq. (6), p. 11 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn true_anomaly_rad(eccentric_anomaly_rad: f64, eccentricity: f64) -> Result<f64, Error> {
    finite(eval_true(&Settings::DEFAULT, &[eccentric_anomaly_rad, eccentricity])?.value)
}

forms_plain! {
    plain true_anomaly_rad, u true_anomaly_rad_u, propagate true_anomaly_rad_propagate,
    eval eval_true, n 2, args (eccentric_anomaly_rad, eccentricity)
}

// ---------------------------------------------------------------------------------------------------
// d, e. sky offsets and the line of sight coordinate

/// North, east and z of the block in the module documentation, each with the gradient with respect to
/// `[a, e, i, node, w, E]`. The unit of the three values is the unit of `a`.
fn position(a: f64, e: f64, i: f64, node: f64, w: f64, ea: f64) -> [(f64, [f64; 6]); 3] {
    let q = q_of(e, ea);
    let r = a * q;
    let (f, df_dea, df_de) = true_anomaly_parts(e, ea);
    let u = w + f;
    let (su, cu) = (sin(u), cos(u));
    let (sn, cn) = (sin(node), cos(node));
    let (si, ci) = (sin(i), cos(i));
    let north = cn * cu - sn * su * ci;
    let east = sn * cu + cn * su * ci;
    let z = si * su;
    let (dr_a, dr_e, anomaly_derivative) = (q, -a * cos(ea), a * e * sin(ea));
    let make = |x: f64, du: f64, di: f64, dnode: f64| {
        (
            r * x,
            [
                dr_a * x,
                dr_e * x + r * du * df_de,
                r * di,
                r * dnode,
                r * du,
                anomaly_derivative * x + r * du * df_dea,
            ],
        )
    };
    [
        make(north, -cn * su - sn * cu * ci, sn * su * si, -east),
        make(east, -sn * su + cn * cu * ci, -cn * su * si, north),
        make(z, si * cu, ci * su, 0.0),
    ]
}

const SKY_LIMITS: [Limit; 6] = [
    ("semi_major_axis_arcsec", 0.0, INF),
    ("eccentricity", 0.0, 1.0),
    ("inclination_rad", 0.0, PI),
    ("node_rad", -INF, INF),
    ("pericentre_rad", -INF, INF),
    ("eccentric_anomaly_rad", -INF, INF),
];

fn check_sky(x: &[f64; 6]) -> Result<(), Error> {
    positive(x[0], "semi_major_axis_arcsec")?;
    eccentricity(x[1])?;
    inclination(x[2])?;
    angle(x[3], "node_rad")?;
    angle(x[4], "pericentre_rad")?;
    angle(x[5], "eccentric_anomaly_rad")
}

fn eval_north(_s: &Settings, x: &[f64; 6]) -> Result<Eval<6>, Error> {
    check_sky(x)?;
    let (value, grad) = position(x[0], x[1], x[2], x[3], x[4], x[5])[0];
    Ok(Eval {
        value,
        grad,
        svar: 0.0,
        limits: SKY_LIMITS,
    })
}

fn eval_east(_s: &Settings, x: &[f64; 6]) -> Result<Eval<6>, Error> {
    check_sky(x)?;
    let (value, grad) = position(x[0], x[1], x[2], x[3], x[4], x[5])[1];
    Ok(Eval {
        value,
        grad,
        svar: 0.0,
        limits: SKY_LIMITS,
    })
}

/// The offset of the star to the north of the black hole, `r (cos(node) cos u - sin(node) sin u cos i)`
/// with `u = w + f` (derived; the orbit elements and the sign rules are in the module documentation). `a`
/// is an angle on the sky.
///
/// Units: arcseconds for `a` and the result; angles in radians. Range: `a` above 0, `0 <= e < 1`, `i` from
/// 0 to pi, other angles finite. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let n = ricemath_blackhole::orbit::sky_offset_north_arcsec(0.1, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap();
/// assert_eq!(n, 0.1);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#sky_offset_north_arcsec`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn sky_offset_north_arcsec(
    semi_major_axis_arcsec: f64,
    eccentricity: f64,
    inclination_rad: f64,
    node_rad: f64,
    pericentre_rad: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    finite(
        eval_north(
            &Settings::DEFAULT,
            &[
                semi_major_axis_arcsec,
                eccentricity,
                inclination_rad,
                node_rad,
                pericentre_rad,
                eccentric_anomaly_rad,
            ],
        )?
        .value,
    )
}

forms_plain! {
    plain sky_offset_north_arcsec, u sky_offset_north_arcsec_u,
    propagate sky_offset_north_arcsec_propagate,
    eval eval_north, n 6, args (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad,
        pericentre_rad, eccentric_anomaly_rad)
}

/// The offset of the star to the east of the black hole, `r (sin(node) cos u + cos(node) sin u cos i)`
/// with `u = w + f` (derived). It is the offset in right ascension times cos(declination). Same arguments,
/// units, range and errors as `sky_offset_north_arcsec`.
///
/// ```
/// let e = ricemath_blackhole::orbit::sky_offset_east_arcsec(0.1, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap();
/// assert_eq!(e, 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#sky_offset_east_arcsec`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn sky_offset_east_arcsec(
    semi_major_axis_arcsec: f64,
    eccentricity: f64,
    inclination_rad: f64,
    node_rad: f64,
    pericentre_rad: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    finite(
        eval_east(
            &Settings::DEFAULT,
            &[
                semi_major_axis_arcsec,
                eccentricity,
                inclination_rad,
                node_rad,
                pericentre_rad,
                eccentric_anomaly_rad,
            ],
        )?
        .value,
    )
}

forms_plain! {
    plain sky_offset_east_arcsec, u sky_offset_east_arcsec_u,
    propagate sky_offset_east_arcsec_propagate,
    eval eval_east, n 6, args (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad,
        pericentre_rad, eccentric_anomaly_rad)
}

// ---------------------------------------------------------------------------------------------------
// f. radial velocity

fn eval_rv(s: &Settings, x: &[f64; 6]) -> Result<Eval<6>, Error> {
    positive(x[0], "mass_msun")?;
    positive(x[1], "semi_major_axis_au")?;
    eccentricity(x[2])?;
    inclination(x[3])?;
    angle(x[4], "pericentre_rad")?;
    angle(x[5], "eccentric_anomaly_rad")?;
    let (m, a, e, i, w, ea) = (x[0], x[1], x[2], x[3], x[4], x[5]);
    let k = &s.constants;
    let (gms, au) = (k.solar_mass_parameter.value(), k.astronomical_unit.value());
    let g = (1.0 - e) * (1.0 + e);
    let scale = sqrt(gms * m / (a * au * g)) / 1000.0;
    let (f, df_dea, df_de) = true_anomaly_parts(e, ea);
    let u = w + f;
    let (si, ci) = (sin(i), cos(i));
    let qq = cos(u) + e * cos(w);
    let value = si * scale * qq;
    let half = crate::exact::ratio(1, 2);
    let grad = [
        half * value / m,
        -half * value / a,
        value * e / g + si * scale * (-sin(u) * df_de + cos(w)),
        ci * scale * qq,
        si * scale * (-sin(u) - e * sin(w)),
        -si * scale * sin(u) * df_dea,
    ];
    Ok(Eval {
        value,
        grad,
        svar: svar(
            value,
            &[(half, k.solar_mass_parameter), (-half, k.astronomical_unit)],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("semi_major_axis_au", 0.0, INF),
            ("eccentricity", 0.0, 1.0),
            ("inclination_rad", 0.0, PI),
            ("pericentre_rad", -INF, INF),
            ("eccentric_anomaly_rad", -INF, INF),
        ],
    })
}

/// The line of sight velocity `dz/dt = K (cos(w + f) + e cos w)` with `K = sin i sqrt(G M / (a (1 - e^2)))`
/// (derived). Positive is away from the observer. It is the Newtonian velocity relative to the black hole,
/// with no relativistic term and no light travel time.
///
/// Units: mass in solar masses, `a` in au, angles in radians; result in km/s. Range: see the module
/// documentation. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// use core::f64::consts::FRAC_PI_2;
/// let v = ricemath_blackhole::orbit::radial_velocity_km_s(1.0, 1.0, 0.0, FRAC_PI_2, 0.0, 0.0).unwrap();
/// assert!(v > 29.0 && v < 31.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#radial_velocity_km_s`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn radial_velocity_km_s(
    mass_msun: f64,
    semi_major_axis_au: f64,
    eccentricity: f64,
    inclination_rad: f64,
    pericentre_rad: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    radial_velocity_km_s_with(
        &Settings::DEFAULT,
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad,
    )
}

measured_forms! {
    plain radial_velocity_km_s, with radial_velocity_km_s_with, u radial_velocity_km_s_u,
    propagate radial_velocity_km_s_propagate,
    eval eval_rv, n 6, args (mass_msun, semi_major_axis_au, eccentricity, inclination_rad,
        pericentre_rad, eccentric_anomaly_rad)
}

// ---------------------------------------------------------------------------------------------------
// g. Schwarzschild precession

fn eval_precession(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    positive(x[0], "mass_msun")?;
    positive(x[1], "semi_major_axis_au")?;
    eccentricity(x[2])?;
    let k = &s.constants;
    let (gms, au, c) = (
        k.solar_mass_parameter.value(),
        k.astronomical_unit.value(),
        k.speed_of_light.value(),
    );
    let g = (1.0 - x[2]) * (1.0 + x[2]);
    let value = 6.0 * PI * gms * x[0] / (c * c * au * x[1] * g);
    Ok(Eval {
        value,
        grad: [value / x[0], -value / x[1], 2.0 * x[2] * value / g],
        svar: svar(
            value,
            &[
                (1.0, k.solar_mass_parameter),
                (-2.0, k.speed_of_light),
                (-1.0, k.astronomical_unit),
            ],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("semi_major_axis_au", 0.0, INF),
            ("eccentricity", 0.0, 1.0),
        ],
    })
}

/// The advance of the pericentre in one orbit, `6 pi G M / (c^2 a (1 - e^2))`, in the direction of the
/// motion (derived). It is the first post-Newtonian order for a hole with no spin.
///
/// Units: mass in solar masses, `a` in au; result in radians. Range: mass and `a` above 0,
/// `0 <= e < 1`. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let d = ricemath_blackhole::orbit::schwarzschild_precession_rad(4.0e6, 1000.0, 0.0).unwrap();
/// assert!(d > 7.0e-4 && d < 8.0e-4);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#schwarzschild_precession_rad`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn schwarzschild_precession_rad(
    mass_msun: f64,
    semi_major_axis_au: f64,
    eccentricity: f64,
) -> Result<f64, Error> {
    schwarzschild_precession_rad_with(
        &Settings::DEFAULT,
        mass_msun,
        semi_major_axis_au,
        eccentricity,
    )
}

measured_forms! {
    plain schwarzschild_precession_rad, with schwarzschild_precession_rad_with,
    u schwarzschild_precession_rad_u, propagate schwarzschild_precession_rad_propagate,
    eval eval_precession, n 3, args (mass_msun, semi_major_axis_au, eccentricity)
}

// ---------------------------------------------------------------------------------------------------
// h. relativistic redshift

fn eval_redshift(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    positive(x[0], "mass_msun")?;
    positive(x[1], "semi_major_axis_au")?;
    eccentricity(x[2])?;
    angle(x[3], "eccentric_anomaly_rad")?;
    let (m, a, e, ea) = (x[0], x[1], x[2], x[3]);
    let kk = &s.constants;
    let (gms, au, c) = (
        kk.solar_mass_parameter.value(),
        kk.astronomical_unit.value(),
        kk.speed_of_light.value(),
    );
    let q = q_of(e, ea);
    let k = gms * m / (c * c * au * a);
    let value = k * (2.0 / q - crate::exact::ratio(1, 2));
    Ok(Eval {
        value,
        grad: [
            value / m,
            -value / a,
            2.0 * k * cos(ea) / (q * q),
            -2.0 * k * e * sin(ea) / (q * q),
        ],
        svar: svar(
            value,
            &[
                (1.0, kk.solar_mass_parameter),
                (-2.0, kk.speed_of_light),
                (-1.0, kk.astronomical_unit),
            ],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("semi_major_axis_au", 0.0, INF),
            ("eccentricity", 0.0, 1.0),
            ("eccentric_anomaly_rad", -INF, INF),
        ],
    })
}

/// The gravitational redshift plus the transverse Doppler term to the order `1/c^2`,
/// `G M / (r c^2) + v^2 / (2 c^2)`, which with `v^2 = G M (2/r - 1/a)` is `(G M / c^2) (2/r - 1/(2 a))`
/// (derived). It has no dimension and is always positive. `c` times this number is added to the radial
/// velocity.
///
/// Units: mass in solar masses, `a` in au, `E` in radians; no unit for the result. Range: mass and `a`
/// above 0, `0 <= e < 1`, `E` finite. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let z = ricemath_blackhole::orbit::relativistic_redshift(4.0e6, 1000.0, 0.5, 0.0).unwrap();
/// assert!(z > 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#relativistic_redshift`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn relativistic_redshift(
    mass_msun: f64,
    semi_major_axis_au: f64,
    eccentricity: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    relativistic_redshift_with(
        &Settings::DEFAULT,
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        eccentric_anomaly_rad,
    )
}

measured_forms! {
    plain relativistic_redshift, with relativistic_redshift_with, u relativistic_redshift_u,
    propagate relativistic_redshift_propagate,
    eval eval_redshift, n 4, args (mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)
}

// ---------------------------------------------------------------------------------------------------
// i. Roemer delay

fn eval_roemer(s: &Settings, x: &[f64; 5]) -> Result<Eval<5>, Error> {
    positive(x[0], "semi_major_axis_au")?;
    eccentricity(x[1])?;
    inclination(x[2])?;
    angle(x[3], "pericentre_rad")?;
    angle(x[4], "eccentric_anomaly_rad")?;
    let k = &s.constants;
    let (au, c) = (k.astronomical_unit.value(), k.speed_of_light.value());
    let (z, g) = position(x[0], x[1], x[2], 0.0, x[3], x[4])[2];
    let t = au / c;
    let value = z * t;
    Ok(Eval {
        value,
        grad: [g[0] * t, g[1] * t, g[2] * t, g[4] * t, g[5] * t],
        svar: svar(
            value,
            &[(1.0, k.astronomical_unit), (-1.0, k.speed_of_light)],
        ),
        limits: [
            ("semi_major_axis_au", 0.0, INF),
            ("eccentricity", 0.0, 1.0),
            ("inclination_rad", 0.0, PI),
            ("pericentre_rad", -INF, INF),
            ("eccentric_anomaly_rad", -INF, INF),
        ],
    })
}

/// The light travel time `z / c` at the time of emission (derived). Arrival time = emission time + this
/// delay + a constant (the light travel time from the black hole). It is positive when the star is
/// farther away than the black hole.
///
/// Units: `a` in au, angles in radians; result in seconds. Range: see the module documentation.
/// Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// use core::f64::consts::FRAC_PI_2;
/// let d = ricemath_blackhole::orbit::roemer_delay_s(1.0, 0.0, FRAC_PI_2, FRAC_PI_2, 0.0).unwrap();
/// assert!(d > 498.0 && d < 500.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#roemer_delay_s`.
/// - Stairs 2003, Eq. (8), p. 11 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn roemer_delay_s(
    semi_major_axis_au: f64,
    eccentricity: f64,
    inclination_rad: f64,
    pericentre_rad: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    roemer_delay_s_with(
        &Settings::DEFAULT,
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad,
    )
}

measured_forms! {
    plain roemer_delay_s, with roemer_delay_s_with, u roemer_delay_s_u,
    propagate roemer_delay_s_propagate,
    eval eval_roemer, n 5, args (semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad,
        eccentric_anomaly_rad)
}

// ---------------------------------------------------------------------------------------------------
// j. Shapiro delay

fn eval_shapiro(s: &Settings, x: &[f64; 5]) -> Result<Eval<5>, Error> {
    positive(x[0], "mass_msun")?;
    eccentricity(x[1])?;
    inclination(x[2])?;
    angle(x[3], "pericentre_rad")?;
    angle(x[4], "eccentric_anomaly_rad")?;
    let (m, e, i, w, ea) = (x[0], x[1], x[2], x[3], x[4]);
    let k = &s.constants;
    let (gms, c) = (k.solar_mass_parameter.value(), k.speed_of_light.value());
    let (se, ce) = (sin(ea), cos(ea));
    let (sw, cw) = (sin(w), cos(w));
    let (si, ci) = (sin(i), cos(i));
    let sq = sqrt((1.0 - e) * (1.0 + e));
    let q = q_of(e, ea);
    let t = sq * se * cw + (ce - e) * sw;
    let arg = q - si * t;
    if arg.is_nan() || arg <= 0.0 {
        return Err(Error::NotFinite { argument: "result" });
    }
    let kk = 2.0 * gms * m / (c * c * c);
    let value = -kk * log(arg);
    let d_arg = [
        -ce - si * (-e * se * cw / sq - sw),
        -ci * t,
        -si * (-sq * se * sw + (ce - e) * cw),
        e * se - si * (sq * ce * cw - se * sw),
    ];
    let f = -kk / arg;
    Ok(Eval {
        value,
        grad: [
            value / m,
            f * d_arg[0],
            f * d_arg[1],
            f * d_arg[2],
            f * d_arg[3],
        ],
        svar: svar(
            value,
            &[(1.0, k.solar_mass_parameter), (-3.0, k.speed_of_light)],
        ),
        limits: [
            ("mass_msun", 0.0, INF),
            ("eccentricity", 0.0, 1.0),
            ("inclination_rad", 0.0, PI),
            ("pericentre_rad", -INF, INF),
            ("eccentric_anomaly_rad", -INF, INF),
        ],
    })
}

/// The extra travel time of light in the field of the black hole,
/// `-(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w))`
/// (derived). It is added to the arrival time, as the Roemer delay is. A constant that depends on the
/// distance of the observer is left out and cannot be seen, so the result is relative to a point with
/// `r - z = a` and it can be negative. It is largest when the star is behind the black hole. It is the first
/// order, with no bending of the path: when the argument of the logarithm is 0 or less (the star exactly
/// behind the hole) the result is `NotFinite`.
///
/// Units: mass in solar masses, angles in radians; result in seconds. Range: see the module
/// documentation. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let d = ricemath_blackhole::orbit::shapiro_delay_s(4.0e6, 0.0, 0.0, 0.0, 1.0).unwrap();
/// assert_eq!(d, 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/orbit.md#shapiro_delay_s`.
/// - Stairs 2003, Eq. (10), p. 11 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn shapiro_delay_s(
    mass_msun: f64,
    eccentricity: f64,
    inclination_rad: f64,
    pericentre_rad: f64,
    eccentric_anomaly_rad: f64,
) -> Result<f64, Error> {
    shapiro_delay_s_with(
        &Settings::DEFAULT,
        mass_msun,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad,
    )
}

measured_forms! {
    plain shapiro_delay_s, with shapiro_delay_s_with, u shapiro_delay_s_u,
    propagate shapiro_delay_s_propagate,
    eval eval_shapiro, n 5, args (mass_msun, eccentricity, inclination_rad, pericentre_rad,
        eccentric_anomaly_rad)
}

#[rustfmt::skip]
#[path = "generated/orbit.rs"]
mod forms;
pub use forms::*;
