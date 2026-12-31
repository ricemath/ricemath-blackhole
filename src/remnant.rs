//! Merger remnants and ringdown: the final spin, the final mass and the recoil speed of a merged binary,
//! and the frequency and quality factor of a quasinormal mode of the remnant.
//!
//! Symbols: `q = m2 / m1` is above 0 and at most 1 (body 1 is the heavier one); `nu = q / (1 + q)^2`;
//! `L` is the direction of the orbital angular momentum. A spin is dimensionless. `spin1_parallel` and
//! `spin2_parallel` are the components along `L` (-1 to 1); `spin1` and `spin2` are lengths (0 to 1);
//! `tilt1_rad` and `tilt2_rad` are the angles between a spin and `L` (0 to pi); `delta_phi_rad` is the
//! angle between the projections of the two spins on the orbital plane.
//!
//! Each kind of calibration set holds the numbers of one paper: `RemnantSpin` (Barausse & Rezzolla 2009),
//! `RadiatedEnergy` (Barausse, Morozova & Rezzolla 2012), `Recoil` (Gerosa & Kesden 2016) and
//! `QuasinormalMode` (Berti, Cardoso & Will 2006). The default of each is a choice of the library and no
//! judgment about papers. The innermost stable circular orbit energy is derived from the definition of a
//! Kerr orbit (`read: none`, `locator: missing`).
//!
//! The derivatives of the `_propagate` forms are exact: they come from forward-mode differentiation of the
//! same code that gives the value.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]

use crate::accretion::{finite, positive};
use crate::kerr::{Limit, combine};
use crate::{
    Error, Measured, Propagated, QuasinormalMode, Settings, Unavailable, Uncertain, UncertainError,
    Warning, WarningKind,
};
use core::f64::consts::PI;
use core::ops::{Add, Div, Mul, Neg, Sub};
use libm::{cbrt, cos, log, pow, sin, sqrt};

const INF: f64 = f64::INFINITY;

// ---------------------------------------------------------------------------------------------------
// Forward-mode differentiation: a value and its partial derivatives for N seeds.

#[derive(Clone, Copy)]
struct D<const N: usize> {
    v: f64,
    d: [f64; N],
}

impl<const N: usize> D<N> {
    fn k(v: f64) -> Self {
        D { v, d: [0.0; N] }
    }
    fn seed(v: f64, i: usize) -> Self {
        let mut d = [0.0; N];
        if let Some(target) = d.get_mut(i) {
            *target = 1.0;
        }
        D { v, d }
    }
    fn chain(self, v: f64, dv: f64) -> Self {
        let mut d = self.d;
        for x in &mut d {
            if *x != 0.0 {
                *x *= dv;
            }
        }
        D { v, d }
    }
    fn sin(self) -> Self {
        self.chain(sin(self.v), cos(self.v))
    }
    fn cos(self) -> Self {
        self.chain(cos(self.v), -sin(self.v))
    }
    /// `self^y` for a positive base.
    fn pow(self, y: Self) -> Self {
        let v = pow(self.v, y.v);
        let lx = log(self.v);
        let mut d = [0.0; N];
        for ((target, derivative), exponent) in d.iter_mut().zip(self.d).zip(y.d) {
            let mut t = 0.0;
            if derivative != 0.0 {
                t += y.v * derivative / self.v;
            }
            if exponent != 0.0 {
                t += lx * exponent;
            }
            *target = v * t;
        }
        D { v, d }
    }
}

macro_rules! dual_op {
    ($tr:ident, $f:ident, |$a:ident, $b:ident| $v:expr, |$ai:ident, $bi:ident, $ad:ident, $bd:ident| $d:expr) => {
        impl<const N: usize> $tr<D<N>> for D<N> {
            type Output = D<N>;
            fn $f(self, rhs: D<N>) -> D<N> {
                let ($a, $b) = (self, rhs);
                let mut d = [0.0; N];
                for ((target, $ad), $bd) in d.iter_mut().zip($a.d).zip($b.d) {
                    let ($ai, $bi) = (&$a, &$b);
                    let _ = ($ai, $bi);
                    let _ = ($ai, $bi);
                    *target = $d;
                }
                D { v: $v, d }
            }
        }
        impl<const N: usize> $tr<f64> for D<N> {
            type Output = D<N>;
            fn $f(self, rhs: f64) -> D<N> {
                $tr::$f(self, D::<N>::k(rhs))
            }
        }
    };
}

dual_op!(Add, add, |a, b| a.v + b.v, |a, b, ad, bd| ad + bd);
dual_op!(Sub, sub, |a, b| a.v - b.v, |a, b, ad, bd| ad - bd);
dual_op!(Mul, mul, |a, b| a.v * b.v, |a, b, ad, bd| {
    let mut t = 0.0;
    if ad != 0.0 {
        t += b.v * ad;
    }
    if bd != 0.0 {
        t += a.v * bd;
    }
    t
});
dual_op!(Div, div, |a, b| a.v / b.v, |a, b, ad, bd| {
    let mut t = 0.0;
    if ad != 0.0 {
        t += ad / b.v;
    }
    if bd != 0.0 {
        t -= a.v * bd / (b.v * b.v);
    }
    t
});

impl<const N: usize> Neg for D<N> {
    type Output = D<N>;
    fn neg(self) -> D<N> {
        D::<N>::k(0.0) - self
    }
}

/// The length of a vector. At the zero vector an input that moves no component has the derivative 0; for an
/// input that moves a component the derivative does not exist (infinite, which the forms report).
fn norm<const N: usize>(parts: &[D<N>]) -> D<N> {
    let mut s = 0.0;
    for p in parts {
        s += p.v * p.v;
    }
    let v = sqrt(s);
    let mut d = [0.0; N];
    for (i, target) in d.iter_mut().enumerate() {
        if v == 0.0 {
            let moved = parts
                .iter()
                .any(|p| p.d.get(i).copied().unwrap_or(0.0) != 0.0);
            *target = if moved { INF } else { 0.0 };
        } else {
            let mut t = 0.0;
            for p in parts {
                if p.d.get(i).copied().unwrap_or(0.0) != 0.0 {
                    t += p.v * p.d.get(i).copied().unwrap_or(0.0);
                }
            }
            *target = t / v;
        }
    }
    D { v, d }
}

/// The variance from the coefficients `first..first + K` of a set: NaN when a coefficient with a standard
/// deviation above 0 has no finite derivative.
fn coefficient_var<const N: usize>(r: &D<N>, first: usize, sds: &[f64]) -> f64 {
    let mut var = 0.0;
    for (g, sd) in r.d.iter().skip(first).zip(sds) {
        if *sd > 0.0 {
            if !g.is_finite() {
                return f64::NAN;
            }
            var += g * g * sd * sd;
        }
    }
    var
}

fn grad_of<const N: usize, const M: usize>(r: &D<N>) -> [f64; M] {
    let mut g = [0.0; M];
    for (target, source) in g.iter_mut().zip(r.d) {
        *target = source;
    }
    g
}

fn coeffs<const N: usize, const K: usize>(first: usize, set: [Measured<f64>; K]) -> [D<N>; K] {
    let mut out = [D::<N>::k(0.0); K];
    for (k, (target, coefficient)) in out.iter_mut().zip(set).enumerate() {
        *target = D::seed(coefficient.value(), first + k);
    }
    out
}

fn sds<const K: usize>(set: [Measured<f64>; K]) -> [f64; K] {
    let mut out = [0.0; K];
    for (target, coefficient) in out.iter_mut().zip(set) {
        *target = coefficient.std_dev();
    }
    out
}

fn all_finite(set: &[Measured<f64>], name: &'static str) -> Result<(), Error> {
    if set.iter().all(|m| m.value().is_finite()) {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument: name })
    }
}

fn mass_ratio(q: f64) -> Result<(), Error> {
    if q.is_finite() && q > 0.0 && q <= 1.0 {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "mass_ratio",
        })
    }
}

fn within(v: f64, lo: f64, hi: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() && v >= lo && v <= hi {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

fn any_finite(v: f64, argument: &'static str) -> Result<(), Error> {
    if v.is_finite() {
        Ok(())
    } else {
        Err(Error::OutOfRange { argument })
    }
}

/// The value, the exact gradient, the variance from the settings and the unclamped form.
struct Ev<const N: usize> {
    value: f64,
    grad: [f64; N],
    raw: f64,
    raw_grad: [f64; N],
    svar: f64,
    limits: [Limit; N],
}

fn unc<const N: usize>(p: Propagated<f64, N>) -> Uncertain<f64> {
    p.output
}

/// Runs `combine` and applies the seam rule of `spec/uncertainty.md` section 3 for a result that is cut at
/// `limit` in absolute value: within 2 standard deviations of the seam the step of the value is 0, so the
/// larger standard deviation (the side that is not cut) is used, with the warning `near_limit`.
fn finish<const N: usize>(
    e: &Ev<N>,
    values: &[f64; N],
    std_devs: &[f64; N],
    correlation: Option<&[[f64; N]; N]>,
    seam: bool,
    name: &'static str,
) -> Result<Propagated<f64, N>, UncertainError> {
    if e.svar.is_nan() {
        return Err(UncertainError::Unavailable(Unavailable {
            reason: "no finite derivative",
        }));
    }
    let limits = e.limits;
    let mut p = combine(
        e.value,
        e.grad,
        values,
        std_devs,
        correlation,
        e.svar,
        limits,
    )?;
    if seam {
        let raw = combine(
            e.raw,
            e.raw_grad,
            values,
            std_devs,
            correlation,
            e.svar,
            limits,
        )?;
        if (e.raw.abs() - 1.0).abs() <= 2.0 * raw.output.std_dev && raw.output.std_dev > 0.0 {
            p.output.std_dev = raw.output.std_dev;
            if p.output.warning.is_none() {
                p.output.warning = Some(Warning {
                    kind: WarningKind::NearLimit,
                    input: name,
                });
            }
        }
    }
    Ok(p)
}

// ---------------------------------------------------------------------------------------------------
// The innermost stable circular orbit of a Kerr hole (derived from the definition).

/// The radius `r` (in `G M / c^2`) of the innermost stable circular orbit for the spin `a` (negative:
/// retrograde). Solves `a = (sqrt(r) / 3)(4 - sqrt(3 r - 2))`. For `|a| < 1/2` Newton steps from `r = 6` are
/// used (the closed form loses digits at small spins); else the closed form.
fn isco_radius(a: f64) -> f64 {
    if a.abs() < 0.5 {
        let mut r = 6.0;
        for _ in 0..60 {
            let f = isco_spin_of_radius(r) - a;
            let step = f / isco_spin_slope(r);
            r -= step;
            if step.abs() <= 4.0 * f64::EPSILON * r.abs() {
                break;
            }
        }
        r
    } else {
        let z1 = 1.0 + cbrt(1.0 - a * a) * (cbrt(1.0 + a) + cbrt(1.0 - a));
        let z2 = sqrt(3.0 * a * a + z1 * z1);
        let sign = if a < 0.0 { -1.0 } else { 1.0 };
        3.0 + z2 - sign * sqrt((3.0 - z1) * (3.0 + z1 + 2.0 * z2))
    }
}

fn isco_spin_of_radius(r: f64) -> f64 {
    sqrt(r) / 3.0 * (4.0 - sqrt(3.0 * r - 2.0))
}

/// `d a / d r` of the equation of the orbit.
fn isco_spin_slope(r: f64) -> f64 {
    let s = sqrt(3.0 * r - 2.0);
    ((4.0 - s) / (2.0 * sqrt(r)) - 3.0 * sqrt(r) / (2.0 * s)) / 3.0
}

/// The energy for each unit of mass on the innermost stable circular orbit, `sqrt(1 - 2 / (3 r))`, with the
/// exact derivative from the implicit derivative of the equation of the orbit.
fn isco_energy<const N: usize>(a: D<N>) -> D<N> {
    let r = isco_radius(a.v);
    let e = sqrt(1.0 - 2.0 / (3.0 * r));
    let de_dr = 1.0 / (3.0 * r * r * e);
    a.chain(e, de_dr / isco_spin_slope(r))
}

// ---------------------------------------------------------------------------------------------------
// Spin vectors

fn vectors<const N: usize>(
    s1: D<N>,
    s2: D<N>,
    t1: D<N>,
    t2: D<N>,
    dphi: D<N>,
) -> ([D<N>; 3], [D<N>; 3]) {
    let zero = D::<N>::k(0.0);
    let c1 = [s1 * t1.sin(), zero, s1 * t1.cos()];
    let c2 = [
        s2 * t2.sin() * dphi.cos(),
        s2 * t2.sin() * dphi.sin(),
        s2 * t2.cos(),
    ];
    (c1, c2)
}

// ---------------------------------------------------------------------------------------------------
// a. final_spin_aligned

fn eval_spin_aligned(s: &Settings, x: &[f64; 3]) -> Result<Ev<3>, Error> {
    mass_ratio(x[0])?;
    within(x[1], -1.0, 1.0, "spin1_parallel")?;
    within(x[2], -1.0, 1.0, "spin2_parallel")?;
    let set = s.remnant_spin;
    let cf = [set.s4, set.s5, set.t0, set.t2, set.t3];
    all_finite(&cf, "remnant_spin")?;
    let q = D::<8>::seed(x[0], 0);
    let (a1, a2) = (D::seed(x[1], 1), D::seed(x[2], 2));
    let [s4, s5, t0, t2, t3] = coeffs::<8, 5>(3, cf);
    let q2 = q * q;
    let at = (a1 + q2 * a2) / (q2 + 1.0);
    let nu = q / ((q + 1.0) * (q + 1.0));
    let raw = at
        + at * nu * (s4 * at + s5 * nu + t0)
        + nu * (D::k(2.0 * sqrt(3.0)) + t2 * nu + t3 * nu * nu);
    let clamped = raw.v.abs() > 1.0;
    let sign = if raw.v < 0.0 { -1.0 } else { 1.0 };
    let (value, grad) = if clamped {
        (sign, [0.0; 3])
    } else {
        (raw.v, grad_of::<8, 3>(&raw))
    };
    Ok(Ev {
        value,
        grad,
        raw: raw.v,
        raw_grad: grad_of::<8, 3>(&raw),
        svar: coefficient_var(&raw, 3, &sds(cf)),
        limits: [
            ("mass_ratio", 0.0, 1.0),
            ("spin1_parallel", -1.0, 1.0),
            ("spin2_parallel", -1.0, 1.0),
        ],
    })
    .map(|mut e| {
        if clamped {
            e.svar = 0.0;
        }
        e
    })
}

/// The final spin of the remnant of an aligned-spin merger, with the form and the coefficients of the setting
/// `remnant_spin` (default set `barausse09_spin_aligned`, Barausse & Rezzolla 2009 Eqs. 1-3; a choice of the
/// library): `a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2)` with
/// `at = (chi1 + q^2 chi2) / (1 + q^2)` (the denominator is `1 + q^2`, not `(1 + q)^2`).
///
/// The result has a sign: negative is opposite to `L`. The formula can give a length above 1; then the result
/// is 1 with its sign. The paper gives a residual of at most 0.0085 for the fit and no scatter (`scatter` is 0).
/// Near the cut the `_u` and `_propagate` forms use the seam rule of `spec/uncertainty.md` section 3.
///
/// Units: dimensionless. Range: `0 < q <= 1`; each parallel spin from -1 to 1. Errors: `OutOfRange`;
/// `NotFinite`.
///
/// ```
/// let a = ricemath_blackhole::remnant::final_spin_aligned(1.0, 0.0, 0.0).unwrap();
/// assert!(a > 0.686 && a < 0.687);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#final_spin_aligned`.
/// - Barausse and Rezzolla 2009, Eqs. 1-3; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_spin_aligned(
    mass_ratio: f64,
    spin1_parallel: f64,
    spin2_parallel: f64,
) -> Result<f64, Error> {
    final_spin_aligned_with(
        &Settings::DEFAULT,
        mass_ratio,
        spin1_parallel,
        spin2_parallel,
    )
}

/// `final_spin_aligned` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `final_spin_aligned` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_spin_aligned_with(
    settings: &Settings,
    mass_ratio: f64,
    spin1_parallel: f64,
    spin2_parallel: f64,
) -> Result<f64, Error> {
    finite(eval_spin_aligned(settings, &[mass_ratio, spin1_parallel, spin2_parallel])?.value)
}

/// `final_spin_aligned` with one `Measured` for each input: the result and its standard deviation (inputs and
/// coefficients), with `near_limit` or `outside_calibration` warnings where they apply.
///
/// # References
///
/// Same as `final_spin_aligned` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_spin_aligned_u(
    settings: &Settings,
    mass_ratio: Measured<f64>,
    spin1_parallel: Measured<f64>,
    spin2_parallel: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    final_spin_aligned_propagate(
        settings,
        &[
            mass_ratio.value(),
            spin1_parallel.value(),
            spin2_parallel.value(),
        ],
        &[
            mass_ratio.std_dev(),
            spin1_parallel.std_dev(),
            spin2_parallel.std_dev(),
        ],
        None,
    )
    .map(unc)
}

/// The low-level form of `final_spin_aligned`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `final_spin_aligned` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_spin_aligned_propagate(
    settings: &Settings,
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let e = eval_spin_aligned(settings, values)?;
    finite(e.value)?;
    finish(&e, values, std_devs, correlation, true, "spin1_parallel")
}

// ---------------------------------------------------------------------------------------------------
// b. final_spin

fn eval_final_spin(s: &Settings, x: &[f64; 6]) -> Result<Ev<6>, Error> {
    mass_ratio(x[0])?;
    within(x[1], 0.0, 1.0, "spin1")?;
    within(x[2], 0.0, 1.0, "spin2")?;
    within(x[3], 0.0, PI, "tilt1_rad")?;
    within(x[4], 0.0, PI, "tilt2_rad")?;
    any_finite(x[5], "delta_phi_rad")?;
    let set = s.remnant_spin;
    let cf = [set.s4, set.s5, set.t0, set.t2, set.t3];
    all_finite(&cf, "remnant_spin")?;
    let q = D::<11>::seed(x[0], 0);
    let (s1, s2) = (D::seed(x[1], 1), D::seed(x[2], 2));
    let (t1, t2a) = (D::seed(x[3], 3), D::seed(x[4], 4));
    let dphi = D::seed(x[5], 5);
    let [s4, s5, t0, t2, t3] = coeffs::<11, 5>(6, cf);
    let (c1, c2) = vectors(s1, s2, t1, t2a, dphi);
    let opq = q + 1.0;
    let opq2 = opq * opq;
    let q2 = q * q;
    let chit = [
        (c1[0] + q2 * c2[0]) / opq2,
        (c1[1] + q2 * c2[1]) / opq2,
        (c1[2] + q2 * c2[2]) / opq2,
    ];
    let nu = q / opq2;
    let chit2 = chit[0] * chit[0] + chit[1] * chit[1] + chit[2] * chit[2];
    let w = q2 + 1.0;
    let l = D::k(2.0 * sqrt(3.0))
        + t2 * nu
        + t3 * nu * nu
        + s4 * (opq2 * opq2) / (w * w) * chit2
        + (s5 * nu + t0 + 2.0) * opq2 / w * chit[2];
    let raw = norm(&[chit[0], chit[1], chit[2] + nu * l]);
    let clamped = raw.v > 1.0;
    let (value, grad) = if clamped {
        (1.0, [0.0; 6])
    } else {
        (raw.v, grad_of::<11, 6>(&raw))
    };
    Ok(Ev {
        value,
        grad,
        raw: raw.v,
        raw_grad: grad_of::<11, 6>(&raw),
        svar: if clamped {
            0.0
        } else {
            coefficient_var(&raw, 6, &sds(cf))
        },
        limits: [
            ("mass_ratio", 0.0, 1.0),
            ("spin1", 0.0, 1.0),
            ("spin2", 0.0, 1.0),
            ("tilt1_rad", 0.0, PI),
            ("tilt2_rad", 0.0, PI),
            ("delta_phi_rad", -INF, INF),
        ],
    })
}

/// The final spin of a merger of two spinning holes with tilts, with the coefficients of the setting
/// `remnant_spin` (default set `barausse09_spin_aligned`, a choice of the library) and the form of Gerosa &
/// Kesden 2016 Eqs. 42-43: the length of the vector `chit + nu l L` with
/// `chit = (chi1 + q^2 chi2) / (1 + q)^2` as a vector.
///
/// The angles are those near the merger (a separation of about 10 G M / c^2 or less); the spins precess before
/// that, and the caller must give the angles at that separation. The formula can give a length above 1; then
/// the result is 1. The uncertain forms use the seam rule of `spec/uncertainty.md` section 3 near that cut.
/// With both tilts 0 the result equals `final_spin_aligned` when that is positive. The paper gives no
/// scatter (`scatter` is 0).
///
/// Units: dimensionless; angles in radians. Range: `0 < q <= 1`; spins from 0 to 1; tilts from 0 to pi;
/// `delta_phi_rad` any finite number. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let a = ricemath_blackhole::remnant::final_spin(1.0, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap();
/// assert!(a > 0.686 && a < 0.687);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#final_spin`.
/// - Gerosa and Kesden 2016, Eqs. 42, 43; formula; read: direct.
/// - Barausse and Rezzolla 2009, Eqs. 1-3; constants; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_spin(
    mass_ratio: f64,
    spin1: f64,
    spin2: f64,
    tilt1_rad: f64,
    tilt2_rad: f64,
    delta_phi_rad: f64,
) -> Result<f64, Error> {
    final_spin_with(
        &Settings::DEFAULT,
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
    )
}

/// `final_spin` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `final_spin` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_spin_with(
    settings: &Settings,
    mass_ratio: f64,
    spin1: f64,
    spin2: f64,
    tilt1_rad: f64,
    tilt2_rad: f64,
    delta_phi_rad: f64,
) -> Result<f64, Error> {
    finite(
        eval_final_spin(
            settings,
            &[
                mass_ratio,
                spin1,
                spin2,
                tilt1_rad,
                tilt2_rad,
                delta_phi_rad,
            ],
        )?
        .value,
    )
}

/// `final_spin` with one `Measured` for each input: the result and its standard deviation (inputs and
/// coefficients).
///
/// # References
///
/// Same as `final_spin` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_spin_u(
    settings: &Settings,
    mass_ratio: Measured<f64>,
    spin1: Measured<f64>,
    spin2: Measured<f64>,
    tilt1_rad: Measured<f64>,
    tilt2_rad: Measured<f64>,
    delta_phi_rad: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    let a = [
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
    ];
    final_spin_propagate(
        settings,
        &a.map(|m| m.value()),
        &a.map(|m| m.std_dev()),
        None,
    )
    .map(unc)
}

/// The low-level form of `final_spin`: values, standard deviations, an optional correlation matrix; gives
/// the exact gradient. A point where the vector has no derivative (length 0) gives `Unavailable` when an input
/// with a standard deviation above 0 moves the vector.
///
/// # References
///
/// Same as `final_spin` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_spin_propagate(
    settings: &Settings,
    values: &[f64; 6],
    std_devs: &[f64; 6],
    correlation: Option<&[[f64; 6]; 6]>,
) -> Result<Propagated<f64, 6>, UncertainError> {
    let e = eval_final_spin(settings, values)?;
    finite(e.value)?;
    finish(&e, values, std_devs, correlation, true, "mass_ratio")
}

// ---------------------------------------------------------------------------------------------------
// c. final_mass_fraction

fn eval_mass_fraction(s: &Settings, x: &[f64; 3]) -> Result<Ev<3>, Error> {
    mass_ratio(x[0])?;
    within(x[1], -1.0, 1.0, "spin1_parallel")?;
    within(x[2], -1.0, 1.0, "spin2_parallel")?;
    let set = s.radiated_energy;
    let cf = [set.p0, set.p1];
    all_finite(&cf, "radiated_energy")?;
    let q = D::<5>::seed(x[0], 0);
    let (a1, a2) = (D::seed(x[1], 1), D::seed(x[2], 2));
    let [p0, p1] = coeffs::<5, 2>(3, cf);
    let opq = q + 1.0;
    let opq2 = opq * opq;
    let at = (a1 + q * q * a2) / opq2;
    let nu = q / opq2;
    let e = isco_energy(at);
    let erad = nu * (-e + 1.0) + nu * nu * 4.0 * (p0 * 4.0 + p1 * at * (at + 1.0) * 16.0 + e - 1.0);
    let value = -erad + 1.0;
    Ok(Ev {
        value: value.v,
        grad: grad_of::<5, 3>(&value),
        raw: value.v,
        raw_grad: grad_of::<5, 3>(&value),
        svar: coefficient_var(&value, 3, &sds(cf)),
        limits: [
            ("mass_ratio", 0.0, 1.0),
            ("spin1_parallel", -1.0, 1.0),
            ("spin2_parallel", -1.0, 1.0),
        ],
    })
}

/// The final mass divided by the total mass at infinite separation, `M_f / (m1 + m2) = 1 - E_rad / M`, with
/// `E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1)` (Barausse,
/// Morozova & Rezzolla 2012 Eqs. 13 and 18) and the coefficients `p0` and `p1` of the setting
/// `radiated_energy` (default set `bmr12_radiated_energy_equal_mass`, a choice of the library).
///
/// Here `at = (chi1 + q^2 chi2) / (1 + q)^2` (the denominator differs from `final_spin_aligned`). For spins
/// with a tilt the caller gives the components along `L`. `E_ISCO(at)` is the energy for each unit of mass
/// on the innermost stable circular orbit of a Kerr hole (derived from the definition). The record gives no
/// scatter (`scatter` is 0).
///
/// Units: dimensionless. Range: `0 < q <= 1`; each parallel spin from -1 to 1. Errors: `OutOfRange`;
/// `NotFinite`.
///
/// ```
/// let f = ricemath_blackhole::remnant::final_mass_fraction(1.0, 0.0, 0.0).unwrap();
/// assert!(f > 0.951 && f < 0.952);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#final_mass_fraction`.
/// - Barausse et al. 2012, Eqs. 13, 18; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_mass_fraction(
    mass_ratio: f64,
    spin1_parallel: f64,
    spin2_parallel: f64,
) -> Result<f64, Error> {
    final_mass_fraction_with(
        &Settings::DEFAULT,
        mass_ratio,
        spin1_parallel,
        spin2_parallel,
    )
}

/// `final_mass_fraction` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `final_mass_fraction` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn final_mass_fraction_with(
    settings: &Settings,
    mass_ratio: f64,
    spin1_parallel: f64,
    spin2_parallel: f64,
) -> Result<f64, Error> {
    finite(eval_mass_fraction(settings, &[mass_ratio, spin1_parallel, spin2_parallel])?.value)
}

/// `final_mass_fraction` with one `Measured` for each input: the result and its standard deviation.
///
/// # References
///
/// Same as `final_mass_fraction` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_mass_fraction_u(
    settings: &Settings,
    mass_ratio: Measured<f64>,
    spin1_parallel: Measured<f64>,
    spin2_parallel: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    let a = [mass_ratio, spin1_parallel, spin2_parallel];
    final_mass_fraction_propagate(
        settings,
        &a.map(|m| m.value()),
        &a.map(|m| m.std_dev()),
        None,
    )
    .map(unc)
}

/// The low-level form of `final_mass_fraction`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `final_mass_fraction` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn final_mass_fraction_propagate(
    settings: &Settings,
    values: &[f64; 3],
    std_devs: &[f64; 3],
    correlation: Option<&[[f64; 3]; 3]>,
) -> Result<Propagated<f64, 3>, UncertainError> {
    let e = eval_mass_fraction(settings, values)?;
    finite(e.value)?;
    finish(&e, values, std_devs, correlation, false, "mass_ratio")
}

// ---------------------------------------------------------------------------------------------------
// d. recoil_speed_km_s

fn eval_recoil(s: &Settings, x: &[f64; 7]) -> Result<Ev<7>, Error> {
    mass_ratio(x[0])?;
    within(x[1], 0.0, 1.0, "spin1")?;
    within(x[2], 0.0, 1.0, "spin2")?;
    within(x[3], 0.0, PI, "tilt1_rad")?;
    within(x[4], 0.0, PI, "tilt2_rad")?;
    any_finite(x[5], "delta_phi_rad")?;
    any_finite(x[6], "phase_rad")?;
    let set = s.recoil;
    let cf = [
        set.a_km_s,
        set.b,
        set.h_km_s,
        set.v11_km_s,
        set.va_km_s,
        set.vb_km_s,
        set.vc_km_s,
        set.c2_km_s,
        set.c3_km_s,
        set.zeta_deg,
    ];
    all_finite(&cf, "recoil")?;
    let q = D::<17>::seed(x[0], 0);
    let (s1, s2) = (D::seed(x[1], 1), D::seed(x[2], 2));
    let (t1, t2) = (D::seed(x[3], 3), D::seed(x[4], 4));
    let (dphi, phase) = (D::seed(x[5], 5), D::seed(x[6], 6));
    let [a, b, h, v11, va, vb, vc, c2, c3, zeta] = coeffs::<17, 10>(7, cf);
    let (c1v, c2v) = vectors(s1, s2, t1, t2, dphi);
    let opq = q + 1.0;
    let opq2 = opq * opq;
    let q2 = q * q;
    let nu = q / opq2;
    let chit = [
        (c1v[0] + q2 * c2v[0]) / opq2,
        (c1v[1] + q2 * c2v[1]) / opq2,
        (c1v[2] + q2 * c2v[2]) / opq2,
    ];
    let delta = [
        (c1v[0] - q * c2v[0]) / opq,
        (c1v[1] - q * c2v[1]) / opq,
        (c1v[2] - q * c2v[2]) / opq,
    ];
    let xp = chit[2];
    let dpar = delta[2];
    let dperp = norm(&[delta[0], delta[1]]);
    let cperp = norm(&[chit[0], chit[1]]);
    let nu2 = nu * nu;
    let vm = a * nu2 * ((-q + 1.0) / opq) * (b * nu + 1.0);
    let vperp = h * nu2 * dpar;
    let vpar = nu2
        * 16.0
        * (dperp * (v11 + va * xp * 2.0 + vb * xp * xp * 4.0 + vc * xp * xp * xp * 8.0)
            + cperp * dpar * 2.0 * (c2 + c3 * xp * 2.0))
        * phase.cos();
    let zr = zeta * PI / 180.0;
    let speed = norm(&[vm + vperp * zr.cos(), vperp * zr.sin(), vpar]);
    Ok(Ev {
        value: speed.v,
        grad: grad_of::<17, 7>(&speed),
        raw: speed.v,
        raw_grad: grad_of::<17, 7>(&speed),
        svar: coefficient_var(&speed, 7, &sds(cf)),
        limits: [
            ("mass_ratio", 0.0, 1.0),
            ("spin1", 0.0, 1.0),
            ("spin2", 0.0, 1.0),
            ("tilt1_rad", 0.0, PI),
            ("tilt2_rad", 0.0, PI),
            ("delta_phi_rad", -INF, INF),
            ("phase_rad", -INF, INF),
        ],
    })
}

/// The recoil speed of the remnant in km/s: `v = sqrt(vm^2 + 2 vm vs cos(zeta) + vs^2 + vp^2)` with the
/// mass asymmetry term, the in-plane spin term and the term along `L` of Gerosa & Kesden 2016 Eqs. 44-47 and
/// the coefficients of the setting `recoil` (default set `gerosa_kesden16_kick`, a choice of the library).
/// `Delta = (chi1 - q chi2) / (1 + q)` and `chit` is the vector of `final_spin`; `_par` is the component
/// along `L` with its sign and `_perp` the length of the component in the orbital plane.
///
/// `phase_rad` is the angle `Theta` of the paper. It is not known for a real merger: the user draws it (the
/// paper takes it uniform from 0 to pi). The value pi/2 removes the term along `L`. The angles are those near
/// the merger (a separation of about 10 G M / c^2 or less). The record gives no scatter (`scatter` is 0).
///
/// At a point where `Delta_perp`, `chit_perp` or the speed is 0, an input that does not move that vector has
/// the derivative 0; for an input that moves it the derivative does not exist, and the `_propagate` form
/// gives `Unavailable` when that input has a standard deviation above 0. The gradient entry of an exact
/// input is 0.
///
/// Units: km/s; angles in radians. Range: `0 < q <= 1`; spins from 0 to 1; tilts from 0 to pi; the angles
/// `delta_phi_rad` and `phase_rad` any finite number. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let v = ricemath_blackhole::remnant::recoil_speed_km_s(0.36, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap();
/// assert!(v > 174.0 && v < 177.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#recoil_speed_km_s`.
/// - Gerosa and Kesden 2016, Eqs. 44-47; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn recoil_speed_km_s(
    mass_ratio: f64,
    spin1: f64,
    spin2: f64,
    tilt1_rad: f64,
    tilt2_rad: f64,
    delta_phi_rad: f64,
    phase_rad: f64,
) -> Result<f64, Error> {
    recoil_speed_km_s_with(
        &Settings::DEFAULT,
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
        phase_rad,
    )
}

/// `recoil_speed_km_s` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `recoil_speed_km_s` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn recoil_speed_km_s_with(
    settings: &Settings,
    mass_ratio: f64,
    spin1: f64,
    spin2: f64,
    tilt1_rad: f64,
    tilt2_rad: f64,
    delta_phi_rad: f64,
    phase_rad: f64,
) -> Result<f64, Error> {
    finite(
        eval_recoil(
            settings,
            &[
                mass_ratio,
                spin1,
                spin2,
                tilt1_rad,
                tilt2_rad,
                delta_phi_rad,
                phase_rad,
            ],
        )?
        .value,
    )
}

/// `recoil_speed_km_s` with one `Measured` for each input: the result and its standard deviation.
///
/// # References
///
/// Same as `recoil_speed_km_s` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn recoil_speed_km_s_u(
    settings: &Settings,
    mass_ratio: Measured<f64>,
    spin1: Measured<f64>,
    spin2: Measured<f64>,
    tilt1_rad: Measured<f64>,
    tilt2_rad: Measured<f64>,
    delta_phi_rad: Measured<f64>,
    phase_rad: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    let a = [
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
        phase_rad,
    ];
    recoil_speed_km_s_propagate(
        settings,
        &a.map(|m| m.value()),
        &a.map(|m| m.std_dev()),
        None,
    )
    .map(unc)
}

/// The low-level form of `recoil_speed_km_s`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `recoil_speed_km_s` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn recoil_speed_km_s_propagate(
    settings: &Settings,
    values: &[f64; 7],
    std_devs: &[f64; 7],
    correlation: Option<&[[f64; 7]; 7]>,
) -> Result<Propagated<f64, 7>, UncertainError> {
    let e = eval_recoil(settings, values)?;
    finite(e.value)?;
    finish(&e, values, std_devs, correlation, false, "mass_ratio")
}

// ---------------------------------------------------------------------------------------------------
// e. qnm_frequency_hz and f. qnm_quality_factor

fn spin_final(j: f64) -> Result<(), Error> {
    if j.is_finite() && (0.0..1.0).contains(&j) {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "spin_final",
        })
    }
}

fn eval_qnm_frequency(s: &Settings, mode: &QuasinormalMode, x: &[f64; 2]) -> Result<Ev<2>, Error> {
    positive(x[0], "mass_final_msun")?;
    spin_final(x[1])?;
    let cf = [mode.f1, mode.f2, mode.f3];
    all_finite(&cf, "quasinormal_mode")?;
    let (c, gm) = (s.constants.speed_of_light, s.constants.solar_mass_parameter);
    let m = D::<7>::seed(x[0], 0);
    let j = D::seed(x[1], 1);
    let [f1, f2, f3] = coeffs::<7, 3>(2, cf);
    let (c_d, gm_d) = (D::seed(c.value(), 5), D::seed(gm.value(), 6));
    let big_f = f1 + f2 * (-j + 1.0).pow(f3);
    let value = big_f * c_d * c_d * c_d / (gm_d * m * (2.0 * PI));
    let mut var = coefficient_var(&value, 2, &sds(cf));
    let kv = [c.std_dev(), gm.std_dev()];
    for (i, sd) in kv.iter().enumerate() {
        if *sd > 0.0 {
            var += value.d.get(5 + i).copied().unwrap_or(0.0)
                * value.d.get(5 + i).copied().unwrap_or(0.0)
                * sd
                * sd;
        }
    }
    Ok(Ev {
        value: value.v,
        grad: grad_of::<7, 2>(&value),
        raw: value.v,
        raw_grad: grad_of::<7, 2>(&value),
        svar: var,
        limits: [("mass_final_msun", 0.0, INF), ("spin_final", 0.0, 1.0)],
    })
}

/// The frequency in Hz of a quasinormal mode of the remnant, `f = F c^3 / (2 pi G M_f)` with
/// `F = f1 + f2 (1 - j)^f3` (Berti, Cardoso & Will 2006, the fit form of Eq. E1) for the final spin `j`.
/// `G M_f` is `constants.solar_mass_parameter` times the mass in solar masses.
///
/// `mode` is a reference to a `QuasinormalMode`; `&settings.quasinormal_mode` is the default mode
/// (`berti06_l2_m2_n0`, a choice of the library). The mass and the frequency are those in the frame of the
/// hole: for a source at redshift `z` the caller gives the mass times `(1 + z)`. The largest fit error of
/// each set, in per cent, is in the documentation of the set; `scatter` is 0. A spin above the range of the
/// set (`0.99`) gives the warning `outside_calibration` in the `_u` and `_propagate` forms.
///
/// Units: mass in solar masses; result in Hz. Range: mass above 0; `0 <= spin_final < 1`. Errors:
/// `OutOfRange`; `NotFinite`.
///
/// ```
/// use ricemath_blackhole::{remnant::qnm_frequency_hz, Settings};
/// let s = Settings::DEFAULT;
/// let f = qnm_frequency_hz(&s.quasinormal_mode, 10.0, 0.0).unwrap();
/// assert!(f > 1185.0 && f < 1195.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#qnm_frequency_hz`.
/// - Berti et al. 2006, Eq. E1; Tables VIII to X; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn qnm_frequency_hz(
    mode: &QuasinormalMode,
    mass_final_msun: f64,
    spin_final: f64,
) -> Result<f64, Error> {
    qnm_frequency_hz_with(&Settings::DEFAULT, mode, mass_final_msun, spin_final)
}

/// `qnm_frequency_hz` with the constants of the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `qnm_frequency_hz` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn qnm_frequency_hz_with(
    settings: &Settings,
    mode: &QuasinormalMode,
    mass_final_msun: f64,
    spin_final: f64,
) -> Result<f64, Error> {
    finite(eval_qnm_frequency(settings, mode, &[mass_final_msun, spin_final])?.value)
}

/// `qnm_frequency_hz` with one `Measured` for each input: the result and its standard deviation (inputs,
/// coefficients of the mode and constants), with the warning `outside_calibration` for a spin outside the
/// range of the mode.
///
/// # References
///
/// Same as `qnm_frequency_hz` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn qnm_frequency_hz_u(
    settings: &Settings,
    mode: &QuasinormalMode,
    mass_final_msun: Measured<f64>,
    spin_final: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    qnm_frequency_hz_propagate(
        settings,
        mode,
        &[mass_final_msun.value(), spin_final.value()],
        &[mass_final_msun.std_dev(), spin_final.std_dev()],
        None,
    )
    .map(unc)
}

/// The low-level form of `qnm_frequency_hz`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `qnm_frequency_hz` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn qnm_frequency_hz_propagate(
    settings: &Settings,
    mode: &QuasinormalMode,
    values: &[f64; 2],
    std_devs: &[f64; 2],
    correlation: Option<&[[f64; 2]; 2]>,
) -> Result<Propagated<f64, 2>, UncertainError> {
    let e = eval_qnm_frequency(settings, mode, values)?;
    finite(e.value)?;
    let mut p = finish(&e, values, std_devs, correlation, false, "spin_final")?;
    mark_outside(mode, values[1], &mut p.output);
    Ok(p)
}

fn mark_outside(mode: &QuasinormalMode, j: f64, out: &mut Uncertain<f64>) {
    if j < mode.valid_min_spin_final.value() || j > mode.valid_max_spin_final.value() {
        out.warning = Some(Warning {
            kind: WarningKind::OutsideCalibration,
            input: "spin_final",
        });
    }
}

fn eval_qnm_quality(
    mode: &QuasinormalMode,
    x: impl core::borrow::Borrow<[f64; 1]>,
) -> Result<Ev<1>, Error> {
    let x = x.borrow();
    spin_final(x[0])?;
    let cf = [mode.q1, mode.q2, mode.q3];
    all_finite(&cf, "quasinormal_mode")?;
    let j = D::<4>::seed(x[0], 0);
    let [q1, q2, q3] = coeffs::<4, 3>(1, cf);
    let value = q1 + q2 * (-j + 1.0).pow(q3);
    Ok(Ev {
        value: value.v,
        grad: grad_of::<4, 1>(&value),
        raw: value.v,
        raw_grad: grad_of::<4, 1>(&value),
        svar: coefficient_var(&value, 1, &sds(cf)),
        limits: [("spin_final", 0.0, 1.0)],
    })
}

/// The quality factor of a quasinormal mode, `Q = q1 + q2 (1 - j)^q3` (Berti, Cardoso & Will 2006, the fit
/// form of Eq. E2) for the final spin `j`, with the coefficients of `mode` (`&settings.quasinormal_mode` is
/// the default mode, a choice of the library). It uses no constant, so it has no `_with` form.
///
/// The damping time of the amplitude is `Q / (pi f)`, with `f` from `qnm_frequency_hz`. The mass and the
/// frequency are those in the frame of the hole: for a source at redshift `z` the caller gives the mass
/// times `(1 + z)`. A spin above the range of the set gives the warning `outside_calibration` in the `_u`
/// and `_propagate` forms; `scatter` is 0.
///
/// Units: dimensionless. Range: `0 <= spin_final < 1`. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// use ricemath_blackhole::{remnant::qnm_quality_factor, Settings};
/// let q = qnm_quality_factor(&Settings::DEFAULT.quasinormal_mode, 0.0).unwrap();
/// assert!(q > 2.11 && q < 2.13);
/// ```
///
/// # References
///
/// Method: `docs/methods/remnant.md#qnm_quality_factor`.
/// - Berti et al. 2006, Eq. E2; Tables VIII to X; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn qnm_quality_factor(mode: &QuasinormalMode, spin_final: f64) -> Result<f64, Error> {
    finite(eval_qnm_quality(mode, [spin_final])?.value)
}

/// `qnm_quality_factor` with a `Measured` final spin: the result and its standard deviation (input and
/// coefficients of the mode), with the warning `outside_calibration` for a spin outside the range of the mode.
///
/// # References
///
/// Same as `qnm_quality_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn qnm_quality_factor_u(
    mode: &QuasinormalMode,
    spin_final: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    qnm_quality_factor_propagate(mode, &[spin_final.value()], &[spin_final.std_dev()], None)
        .map(unc)
}

/// The low-level form of `qnm_quality_factor`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `qnm_quality_factor` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn qnm_quality_factor_propagate(
    mode: &QuasinormalMode,
    values: &[f64; 1],
    std_devs: &[f64; 1],
    correlation: Option<&[[f64; 1]; 1]>,
) -> Result<Propagated<f64, 1>, UncertainError> {
    let e = eval_qnm_quality(mode, values)?;
    finite(e.value)?;
    let mut p = finish(&e, values, std_devs, correlation, false, "spin_final")?;
    mark_outside(mode, values[0], &mut p.output);
    Ok(p)
}

#[rustfmt::skip]
#[path = "generated/remnant.rs"]
mod forms;
pub use forms::*;
