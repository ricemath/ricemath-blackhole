//! Binary evolution by gravitational waves: the chirp mass, the eccentricity enhancement of the radiated
//! power, the merger time of a circular or eccentric binary and the stellar hardening time.
//!
//! `m1` and `m2` are the two masses, `M = m1 + m2`, `a` is the semi-major axis of the relative orbit (for a
//! circular orbit the distance between the two bodies) and `e` is the eccentricity. `G` times a mass in solar
//! masses is `constants.solar_mass_parameter` times that mass. The functions a, b, d are derived from their
//! definitions (`read: none`, `locator: missing`); the function c uses the fitted set
//! `mandel21_merger_time_fit` of the setting `eccentric_merger_time`.
//!
//! Functions that use no setting have `name`, `name_u` and `name_propagate` (no `settings` argument).

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]
#![expect(
    clippy::trivially_copy_pass_by_ref,
    reason = "the signatures are the public API"
)]

use crate::accretion::{Eval, finite, measured_forms, positive, svar, unc};
use crate::kerr::{Limit, combine};
use crate::{
    Error, Measured, Propagated, Settings, Uncertain, UncertainError, Warning, WarningKind,
};
use libm::{log, pow};

const INF: f64 = f64::INFINITY;

/// Writes `_u` and `_propagate` of a function that uses no setting, from its `eval` function.
macro_rules! forms_plain {
    (
        plain $plain:ident, u $u:ident, propagate $prop:ident,
        eval $eval:ident, n $n:literal, args ($($a:ident),+)
    ) => {
        #[doc = concat!("`", stringify!($plain), "` with one `Measured` for each input: the result and its \
                         standard deviation, with a `near_limit` warning when an input is within 2 standard \
                         deviations of its limit. The value equals the plain result.")]
        ///
        /// # Errors
        /// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
        pub fn $u($($a: Measured<f64>),+) -> Result<Uncertain<f64>, UncertainError> {
            $prop(&[$($a.value()),+], &[$($a.std_dev()),+], None).map(unc)
        }

        #[doc = concat!("The low-level form of `", stringify!($plain), "`: values, standard deviations and an \
                         optional correlation matrix; gives the exact gradient.")]
        ///
        /// # Errors
        /// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
        pub fn $prop(
            values: &[f64; $n],
            std_devs: &[f64; $n],
            correlation: Option<&[[f64; $n]; $n]>,
        ) -> Result<Propagated<f64, $n>, UncertainError> {
            let e = $eval(&Settings::DEFAULT, values)?;
            finite(e.value)?;
            combine(e.value, e.grad, values, std_devs, correlation, e.svar, e.limits)
        }
    };
}

pub(crate) use forms_plain;

fn eccentricity(e: f64) -> Result<(), Error> {
    if e.is_finite() && (0.0..1.0).contains(&e) {
        Ok(())
    } else {
        Err(Error::OutOfRange {
            argument: "eccentricity",
        })
    }
}

// ---------------------------------------------------------------------------------------------------
// a. chirp mass

fn eval_chirp(_s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    positive(x[0], "mass1_msun")?;
    positive(x[1], "mass2_msun")?;
    let (m1, m2) = (x[0], x[1]);
    let big = m1 + m2;
    let (three_fifths, one_fifth) = (crate::exact::ratio(3, 5), crate::exact::ratio(1, 5));
    let value = pow(m1 * m2, three_fifths) / pow(big, one_fifth);
    let d = |m: f64| value * (three_fifths / m - one_fifth / big);
    Ok(Eval {
        value,
        grad: [d(m1), d(m2)],
        svar: 0.0,
        limits: [("mass1_msun", 0.0, INF), ("mass2_msun", 0.0, INF)],
    })
}

/// The chirp mass `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses (derived). For a source at redshift
/// `z` the detector measures this mass times `(1 + z)`.
///
/// Units: masses in solar masses; result in solar masses. Range: each mass above 0. Errors: `OutOfRange`;
/// `NotFinite`.
///
/// ```
/// let mc = ricemath_blackhole::binary::chirp_mass_msun(1.0e8, 1.0e8).unwrap();
/// assert!((mc / 8.706e7 - 1.0).abs() < 1e-3);
/// ```
///
/// # References
///
/// Method: `docs/methods/binary.md#chirp_mass_msun`.
/// Kind: definition; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn chirp_mass_msun(mass1_msun: f64, mass2_msun: f64) -> Result<f64, Error> {
    finite(eval_chirp(&Settings::DEFAULT, &[mass1_msun, mass2_msun])?.value)
}

forms_plain! {
    plain chirp_mass_msun, u chirp_mass_msun_u, propagate chirp_mass_msun_propagate,
    eval eval_chirp, n 2, args (mass1_msun, mass2_msun)
}

// ---------------------------------------------------------------------------------------------------
// b. eccentricity enhancement

fn eval_enhancement(_s: &Settings, x: &[f64; 1]) -> Result<Eval<1>, Error> {
    let e = x[0];
    eccentricity(e)?;
    let e2 = e * e;
    let g = 1.0 - e2;
    let num = 1.0 + crate::exact::ratio(73, 24) * e2 + crate::exact::ratio(37, 96) * e2 * e2;
    let dnum = crate::exact::ratio(73, 12) * e + crate::exact::ratio(37, 24) * e2 * e;
    let den = pow(g, crate::exact::ratio(7, 2));
    let value = num / den;
    let grad = dnum / den + 7.0 * e * value / g;
    Ok(Eval {
        value,
        grad: [grad],
        svar: 0.0,
        limits: [("eccentricity", 0.0, 1.0)],
    })
}

/// The eccentricity enhancement `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)` (derived). It is the
/// orbit average of the power radiated by a Kepler orbit, divided by the power of the circular orbit with
/// the same `a`. The mean decay rate of the orbit is `da/dt = -(64/5) G^3 m1 m2 M F(e) / (c^5 a^3)`.
///
/// Units: no unit. Range: `0 <= e < 1`. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// assert_eq!(ricemath_blackhole::binary::eccentricity_enhancement(0.0).unwrap(), 1.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/binary.md#eccentricity_enhancement`.
/// - Enoki and Nagashima 2007, Eq. (2.3), p. 3 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn eccentricity_enhancement(eccentricity: f64) -> Result<f64, Error> {
    finite(eval_enhancement(&Settings::DEFAULT, &[eccentricity])?.value)
}

forms_plain! {
    plain eccentricity_enhancement, u eccentricity_enhancement_u, propagate eccentricity_enhancement_propagate,
    eval eval_enhancement, n 1, args (eccentricity)
}

// ---------------------------------------------------------------------------------------------------
// c. merger time

fn eval_merger(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let (m1, m2, a, e) = (x[0], x[1], x[2], x[3]);
    positive(m1, "mass1_msun")?;
    positive(m2, "mass2_msun")?;
    positive(a, "semi_major_axis_pc")?;
    eccentricity(e)?;
    let set = &s.eccentric_merger_time;
    let terms = [
        (set.coefficient_1, set.exponent_1),
        (set.coefficient_2, set.exponent_2),
        (set.coefficient_3, set.exponent_3),
    ];
    for (c, n) in &terms {
        if !(c.value().is_finite() && c.value() >= 0.0 && n.value().is_finite() && n.value() > 0.0)
        {
            return Err(Error::OutOfRange {
                argument: "eccentric_merger_time",
            });
        }
    }
    let k = &s.constants;
    let (gms, c, pc, yr) = (
        k.solar_mass_parameter.value(),
        k.speed_of_light.value(),
        k.parsec.value(),
        k.julian_year.value(),
    );
    let big = m1 + m2;
    let a_m = a * pc;
    let c2 = c * c;
    let a2 = a_m * a_m;
    let tc = crate::exact::ratio(5, 256) * (c2 * c2 * c) * (a2 * a2)
        / (gms * gms * gms * m1 * m2 * big)
        / yr;
    let g = 1.0 - e * e;
    let g72 = pow(g, crate::exact::ratio(7, 2));
    let mut f = 1.0;
    let mut df = 0.0;
    let mut set_var = 0.0;
    if e > 0.0 {
        let lne = log(e);
        for (cf, n) in &terms {
            let en = pow(e, n.value());
            f += cf.value() * en;
            df += cf.value() * n.value() * en / e;
            let dc = tc * en * g72 * cf.std_dev();
            let dn = tc * cf.value() * en * lne * g72 * n.std_dev();
            set_var += dc * dc + dn * dn;
        }
    }
    let value = tc * f * g72;
    let grad = [
        -value * (1.0 / m1 + 1.0 / big),
        -value * (1.0 / m2 + 1.0 / big),
        4.0 * value / a,
        value * (df / f - 7.0 * e / g),
    ];
    let limits: [Limit; 4] = [
        ("mass1_msun", 0.0, INF),
        ("mass2_msun", 0.0, INF),
        ("semi_major_axis_pc", 0.0, INF),
        ("eccentricity", 0.0, 1.0),
    ];
    Ok(Eval {
        value,
        grad,
        svar: svar(
            value,
            &[
                (-3.0, k.solar_mass_parameter),
                (5.0, k.speed_of_light),
                (4.0, k.parsec),
                (-1.0, k.julian_year),
            ],
        ) + set_var,
        limits,
    })
}

/// The time until the semi-major axis is 0, `T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2)`
/// in years, with the terms of the setting `eccentric_merger_time` (default set `mandel21_merger_time_fit`,
/// Mandel 2021 arXiv:2110.09254 Eq. 5, a choice of the library). `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`
/// is the time of a circular orbit (derived from the quadrupole formula: the power
/// `(32/5) G^4 m1^2 m2^2 M / (c^5 a^5)` taken from the orbit energy `-G m1 m2 / (2 a)`). At `e = 0` the
/// result is `T_c` and does not use the set.
///
/// A second convention is in use: the decay time scale `a / |da/dt|` of a circular orbit has the factor
/// `5/64` in place of `5/256`, so it is `4 T_c`; it is not the time to the merger.
///
/// The fit error of the set is below 3 % for `0 <= e <= 0.99999`; its `scatter` is 0 because the record
/// gives none. An eccentricity above the range of the set gives the warning `outside_calibration` in the
/// `_u` and `_propagate` forms.
///
/// Units: masses in solar masses, `a` in parsec; result in years. Range: masses and `a` above 0,
/// `0 <= e < 1`. Errors: `OutOfRange` (also for a setting); `NotFinite`.
///
/// ```
/// let t = ricemath_blackhole::binary::merger_time_yr(1.0e8, 1.0e8, 0.01, 0.0).unwrap();
/// assert!(t > 2.90e6 && t < 2.92e6);
/// ```
///
/// # References
///
/// Method: `docs/methods/binary.md#merger_time_yr`.
/// - Mandel 2021, Eq. 5; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn merger_time_yr(
    mass1_msun: f64,
    mass2_msun: f64,
    semi_major_axis_pc: f64,
    eccentricity: f64,
) -> Result<f64, Error> {
    merger_time_yr_with(
        &Settings::DEFAULT,
        mass1_msun,
        mass2_msun,
        semi_major_axis_pc,
        eccentricity,
    )
}

/// `merger_time_yr` with the settings of the caller. Same units, range and errors.
///
/// # References
///
/// Same as `merger_time_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn merger_time_yr_with(
    settings: &Settings,
    mass1_msun: f64,
    mass2_msun: f64,
    semi_major_axis_pc: f64,
    eccentricity: f64,
) -> Result<f64, Error> {
    finite(
        eval_merger(
            settings,
            &[mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity],
        )?
        .value,
    )
}

/// `merger_time_yr` with one `Measured` for each input: the result and its standard deviation (inputs,
/// constants and coefficients of the set), with the warning `outside_calibration` for an eccentricity
/// outside the range of the set, or `near_limit`.
///
/// # References
///
/// Same as `merger_time_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn merger_time_yr_u(
    settings: &Settings,
    mass1_msun: Measured<f64>,
    mass2_msun: Measured<f64>,
    semi_major_axis_pc: Measured<f64>,
    eccentricity: Measured<f64>,
) -> Result<Uncertain<f64>, UncertainError> {
    merger_time_yr_propagate(
        settings,
        &[
            mass1_msun.value(),
            mass2_msun.value(),
            semi_major_axis_pc.value(),
            eccentricity.value(),
        ],
        &[
            mass1_msun.std_dev(),
            mass2_msun.std_dev(),
            semi_major_axis_pc.std_dev(),
            eccentricity.std_dev(),
        ],
        None,
    )
    .map(unc)
}

/// The low-level form of `merger_time_yr`: values, standard deviations, an optional correlation matrix;
/// gives the exact gradient.
///
/// # References
///
/// Same as `merger_time_yr` in value, units, range and errors; see its method and sources.
///
/// # Errors
/// Returns an error for invalid inputs, settings, standard deviations or correlations, or when uncertainty is unavailable.
pub fn merger_time_yr_propagate(
    settings: &Settings,
    values: &[f64; 4],
    std_devs: &[f64; 4],
    correlation: Option<&[[f64; 4]; 4]>,
) -> Result<Propagated<f64, 4>, UncertainError> {
    let e = eval_merger(settings, values)?;
    finite(e.value)?;
    let mut p = combine(
        e.value,
        e.grad,
        values,
        std_devs,
        correlation,
        e.svar,
        e.limits,
    )?;
    let set = &settings.eccentric_merger_time;
    if values[3] > set.valid_max_eccentricity.value()
        || values[3] < set.valid_min_eccentricity.value()
    {
        p.output.warning = Some(Warning {
            kind: WarningKind::OutsideCalibration,
            input: "eccentricity",
        });
    }
    Ok(p)
}

// ---------------------------------------------------------------------------------------------------
// d. stellar hardening time

fn eval_hardening(s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    let (a, rho, sigma, h) = (x[0], x[1], x[2], x[3]);
    positive(a, "semi_major_axis_pc")?;
    positive(rho, "stellar_density_msun_pc3")?;
    positive(sigma, "velocity_dispersion_km_s")?;
    positive(h, "hardening_rate")?;
    let k = &s.constants;
    let (gms, pc, yr) = (
        k.solar_mass_parameter.value(),
        k.parsec.value(),
        k.julian_year.value(),
    );
    let value = sigma * 1000.0 * pc * pc / (gms * rho * h * a) / yr;
    Ok(Eval {
        value,
        grad: [-value / a, -value / rho, value / sigma, -value / h],
        svar: svar(
            value,
            &[
                (-1.0, k.solar_mass_parameter),
                (2.0, k.parsec),
                (-1.0, k.julian_year),
            ],
        ),
        limits: [
            ("semi_major_axis_pc", 0.0, INF),
            ("stellar_density_msun_pc3", 0.0, INF),
            ("velocity_dispersion_km_s", 0.0, INF),
            ("hardening_rate", 0.0, INF),
        ],
    })
}

/// The hardening time `a / |da/dt| = sigma / (G rho H a)` in years of a binary that loses energy to stars
/// (derived). The dimensionless rate `H` is defined by `d(1/a)/dt = G rho H / sigma`; there is no default
/// for `H`. `sigma` is the velocity dispersion in one dimension.
///
/// Units: `a` in parsec, density in solar masses per cubic parsec, `sigma` in km/s; result in years.
/// Range: each argument above 0. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let t = ricemath_blackhole::binary::stellar_hardening_time_yr(1.0, 1.0e5, 200.0, 16.0).unwrap();
/// assert!(t > 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/binary.md#stellar_hardening_time_yr`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn stellar_hardening_time_yr(
    semi_major_axis_pc: f64,
    stellar_density_msun_pc3: f64,
    velocity_dispersion_km_s: f64,
    hardening_rate: f64,
) -> Result<f64, Error> {
    stellar_hardening_time_yr_with(
        &Settings::DEFAULT,
        semi_major_axis_pc,
        stellar_density_msun_pc3,
        velocity_dispersion_km_s,
        hardening_rate,
    )
}

measured_forms! {
    plain stellar_hardening_time_yr, with stellar_hardening_time_yr_with, u stellar_hardening_time_yr_u, propagate stellar_hardening_time_yr_propagate,
    eval eval_hardening, n 4, args (semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)
}

#[rustfmt::skip]
#[path = "generated/binary.rs"]
mod forms;
pub use forms::*;
