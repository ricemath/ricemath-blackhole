//! Gravitational-wave formulas: the observed frequency, the strain amplitude of a circular binary, the
//! power-law form of the characteristic strain of a background and the Hellings-Downs curve.
//!
//! All four functions are derived from their definitions (`read: none`, `locator: missing`). The functions
//! that use no setting have `name`, `name_u` and `name_propagate`; the other two use constants and have
//! `name_with` too.

#![expect(
    clippy::suboptimal_flops,
    reason = "the written form of a formula must stay as in its paper; fused forms change the bits"
)]
#![expect(
    clippy::trivially_copy_pass_by_ref,
    reason = "the signatures are the public API"
)]

use crate::accretion::{Eval, finite, measured_forms, positive, svar, unc};
use crate::binary::forms_plain;
use crate::kerr::combine;
use crate::{Error, Measured, Propagated, Settings, Uncertain, UncertainError};
use core::f64::consts::PI;
use libm::{cos, log, pow, sin};

const INF: f64 = f64::INFINITY;

// ---------------------------------------------------------------------------------------------------
// e. observed frequency

fn eval_freq(s: &Settings, x: &[f64; 2]) -> Result<Eval<2>, Error> {
    positive(x[0], "orbital_period_yr")?;
    if !(x[1].is_finite() && x[1] >= 0.0) {
        return Err(Error::OutOfRange {
            argument: "redshift",
        });
    }
    let yr = s.constants.julian_year;
    let value = 2.0 / (x[0] * yr.value() * (1.0 + x[1]));
    Ok(Eval {
        value,
        grad: [-value / x[0], -value / (1.0 + x[1])],
        svar: svar(value, &[(-1.0, yr)]),
        limits: [("orbital_period_yr", 0.0, INF), ("redshift", 0.0, INF)],
    })
}

/// The observed frequency `2 / (P (1 + z))` in hertz of the second harmonic, the only one of a circular
/// orbit in the quadrupole formula (derived). `P` is the period in the frame of the source.
///
/// Units: period in years, redshift without unit; result in hertz. Range: period above 0, redshift at
/// least 0. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let f = ricemath_blackhole::gw::gw_frequency_hz(1.0, 0.0).unwrap();
/// assert!((f * 31_557_600.0 / 2.0 - 1.0).abs() < 1e-12);
/// ```
///
/// # References
///
/// Method: `docs/methods/gw.md#gw_frequency_hz`.
/// Kind: definition; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn gw_frequency_hz(orbital_period_yr: f64, redshift: f64) -> Result<f64, Error> {
    gw_frequency_hz_with(&Settings::DEFAULT, orbital_period_yr, redshift)
}

measured_forms! {
    plain gw_frequency_hz, with gw_frequency_hz_with, u gw_frequency_hz_u, propagate gw_frequency_hz_propagate,
    eval eval_freq, n 2, args (orbital_period_yr, redshift)
}

// ---------------------------------------------------------------------------------------------------
// f. strain amplitude

fn eval_strain(s: &Settings, x: &[f64; 3]) -> Result<Eval<3>, Error> {
    positive(x[0], "chirp_mass_msun")?;
    positive(x[1], "gw_frequency_hz")?;
    positive(x[2], "distance_mpc")?;
    let k = &s.constants;
    let (gms, c, pc) = (
        k.solar_mass_parameter.value(),
        k.speed_of_light.value(),
        k.parsec.value(),
    );
    let gm = pow(gms * x[0], crate::exact::ratio(5, 3));
    let pf = pow(PI * x[1], crate::exact::ratio(2, 3));
    let c2 = c * c;
    let value = 4.0 * gm * pf / (c2 * c2 * x[2] * 1.0e6 * pc);
    Ok(Eval {
        value,
        grad: [
            value * crate::exact::ratio(5, 3) / x[0],
            value * crate::exact::ratio(2, 3) / x[1],
            -value / x[2],
        ],
        svar: svar(
            value,
            &[
                (crate::exact::ratio(5, 3), k.solar_mass_parameter),
                (-4.0, k.speed_of_light),
                (-1.0, k.parsec),
            ],
        ),
        limits: [
            ("chirp_mass_msun", 0.0, INF),
            ("gw_frequency_hz", 0.0, INF),
            ("distance_mpc", 0.0, INF),
        ],
    })
}

/// The amplitude `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)` of each of the two polarisations of a
/// circular binary that is seen face-on (derived). With the inclination `i` the amplitudes are
/// `h0 (1 + cos^2 i) / 2` and `h0 cos i`.
///
/// Two equal uses: the redshifted chirp mass, the observed frequency and the luminosity distance; or the
/// chirp mass and the frequency in the frame of the source and the transverse comoving distance. The two
/// give the same number when the luminosity distance is `(1 + z)` times the transverse comoving distance.
/// The root mean square over time and direction, with the squares of the two polarisations added, is
/// `sqrt(2/5) h0`.
///
/// Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
/// Range: each argument above 0. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let h = ricemath_blackhole::gw::strain_amplitude_face_on(1.0e9, 1.0e-8, 100.0).unwrap();
/// assert!(h > 0.0 && h < 1.0e-10);
/// ```
///
/// # References
///
/// Method: `docs/methods/gw.md#strain_amplitude_face_on`.
/// Kind: derived; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn strain_amplitude_face_on(
    chirp_mass_msun: f64,
    gw_frequency_hz: f64,
    distance_mpc: f64,
) -> Result<f64, Error> {
    strain_amplitude_face_on_with(
        &Settings::DEFAULT,
        chirp_mass_msun,
        gw_frequency_hz,
        distance_mpc,
    )
}

measured_forms! {
    plain strain_amplitude_face_on, with strain_amplitude_face_on_with, u strain_amplitude_face_on_u, propagate strain_amplitude_face_on_propagate,
    eval eval_strain, n 3, args (chirp_mass_msun, gw_frequency_hz, distance_mpc)
}

// ---------------------------------------------------------------------------------------------------
// g. characteristic strain of a background

fn eval_hc(_s: &Settings, x: &[f64; 4]) -> Result<Eval<4>, Error> {
    positive(x[0], "frequency_hz")?;
    positive(x[1], "amplitude")?;
    positive(x[2], "reference_frequency_hz")?;
    if !x[3].is_finite() {
        return Err(Error::OutOfRange {
            argument: "spectral_exponent",
        });
    }
    let ratio = x[0] / x[2];
    let value = x[1] * pow(ratio, x[3]);
    Ok(Eval {
        value,
        grad: [
            x[3] * value / x[0],
            value / x[1],
            -x[3] * value / x[2],
            value * log(ratio),
        ],
        svar: 0.0,
        limits: [
            ("frequency_hz", 0.0, INF),
            ("amplitude", 0.0, INF),
            ("reference_frequency_hz", 0.0, INF),
            ("spectral_exponent", -INF, INF),
        ],
    })
}

/// The characteristic strain `h_c = A (f / f_ref)^alpha` of a background (derived). `alpha = -2/3` is the
/// value for circular binaries that lose energy only by gravitational waves. The reference frequency
/// 1 / year is `1.0 / constants.julian_year`. No amplitude of a paper is a default.
///
/// Units: frequencies in hertz, amplitude has no unit; result has no unit. Range: frequency, amplitude and
/// reference frequency above 0; the exponent is any finite number. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// let h = ricemath_blackhole::gw::background_characteristic_strain(1.0e-8, 1.0e-15, 3.0e-8, -0.5).unwrap();
/// assert!(h > 1.0e-15);
/// ```
///
/// # References
///
/// Method: `docs/methods/gw.md#background_characteristic_strain`.
/// Kind: definition; the method section gives the source or the derivation.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn background_characteristic_strain(
    frequency_hz: f64,
    amplitude: f64,
    reference_frequency_hz: f64,
    spectral_exponent: f64,
) -> Result<f64, Error> {
    finite(
        eval_hc(
            &Settings::DEFAULT,
            &[
                frequency_hz,
                amplitude,
                reference_frequency_hz,
                spectral_exponent,
            ],
        )?
        .value,
    )
}

forms_plain! {
    plain background_characteristic_strain, u background_characteristic_strain_u, propagate background_characteristic_strain_propagate,
    eval eval_hc, n 4, args (frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)
}

// ---------------------------------------------------------------------------------------------------
// h. Hellings-Downs curve

fn eval_hd(_s: &Settings, x: &[f64; 1]) -> Result<Eval<1>, Error> {
    let t = x[0];
    if !(t.is_finite() && (0.0..=PI).contains(&t)) {
        return Err(Error::OutOfRange {
            argument: "separation_rad",
        });
    }
    let sh = sin(t / 2.0);
    let xx = sh * sh;
    let (value, grad) = if xx == 0.0 {
        (0.5, 0.0)
    } else {
        let lnx = log(xx);
        let dx = sh * cos(t / 2.0);
        (
            0.5 - xx / 4.0 + 1.5 * xx * lnx,
            if xx.to_bits() == 1.0_f64.to_bits() {
                0.0
            } else {
                (-0.25 + 1.5 * (lnx + 1.0)) * dx
            },
        )
    };
    Ok(Eval {
        value,
        grad: [grad],
        svar: 0.0,
        limits: [("separation_rad", 0.0, PI)],
    })
}

/// The Hellings-Downs correlation of two different pulsars (derived). With `x = (1 - cos(angle)) / 2 =
/// sin^2(angle / 2)` it is `1/2 - x/4 + (3/2) x ln(x)`; the square of the sine gives `x`. Normalisation:
/// at angle 0 the term `x ln(x)` is 0 and the result is 1/2 for two different pulsars in the same
/// direction; a pulsar with itself has 1, because its own term adds 1/2; some texts use a curve that is a
/// constant times this one. The derivative is 0 at angle 0 and at pi.
///
/// Units: angle in radians; result has no unit. Range: from 0 to pi. Errors: `OutOfRange`; `NotFinite`.
///
/// ```
/// assert_eq!(ricemath_blackhole::gw::hellings_downs(0.0).unwrap(), 0.5);
/// ```
///
/// # References
///
/// Method: `docs/methods/gw.md#hellings_downs`.
/// - Romano and Allen 2024, Eq. (48), p. 18 of the arXiv PDF; formula; read: direct.
///
/// # Errors
/// Returns an error when an input or a setting is outside its supported range.
pub fn hellings_downs(separation_rad: f64) -> Result<f64, Error> {
    finite(eval_hd(&Settings::DEFAULT, &[separation_rad])?.value)
}

forms_plain! {
    plain hellings_downs, u hellings_downs_u, propagate hellings_downs_propagate,
    eval eval_hd, n 1, args (separation_rad)
}

#[rustfmt::skip]
#[path = "generated/gw.rs"]
mod forms;
pub use forms::*;
