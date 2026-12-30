//! The worked example of the ratio of two measured numbers in
//! docs/guide/numbers-with-an-uncertainty.md.

#![cfg_attr(
    not(test),
    expect(
        clippy::print_stdout,
        reason = "an example prints and unwraps to stay short"
    )
)]
#![cfg_attr(
    not(test),
    expect(
        clippy::unwrap_used,
        reason = "an example prints and unwraps to stay short"
    )
)]

use ricemath_blackhole::{Measured, Settings, kerr};

/// The text that the example prints: the ratio of two gravitational radii, each with
/// its standard deviation, and the same ratio as a logarithm.
///
/// # Panics
/// Never: the inputs are valid.
#[must_use]
pub(crate) fn ratio_output() -> String {
    let a = kerr::gravitational_radius_u(&Settings::DEFAULT, Measured::new(10.0, 0.5).unwrap())
        .unwrap();
    let b =
        kerr::gravitational_radius_u(&Settings::DEFAULT, Measured::new(6.0, 0.3).unwrap()).unwrap();
    let ratio = a.value / b.value;
    // First order: the relative errors add in quadrature.
    let relative = ((a.std_dev / a.value).powi(2) + (b.std_dev / b.value).powi(2)).sqrt();
    let ratio_sd = ratio * relative;
    // The same relative error as a logarithm: dex = relative / ln(10).
    let dex = relative / core::f64::consts::LN_10;
    format!(
        "ratio: {ratio:.3} +/- {ratio_sd:.3}\nrelative error: {:.1} %\nlog10 ratio: {:.4} +/- {dex:.4} dex\n",
        relative * 100.0,
        ratio.log10()
    )
}

#[cfg_attr(
    test,
    expect(
        dead_code,
        reason = "the test module uses the output function, not main"
    )
)]
fn main() {
    print!("{}", ratio_output());
}
