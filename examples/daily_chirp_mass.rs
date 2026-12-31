//! Example 3 of docs/pages/examples.md: the chirp mass of a merging pair.
#![cfg_attr(
    not(test),
    expect(
        clippy::print_stdout,
        clippy::unwrap_used,
        reason = "an example prints and unwraps to stay short"
    )
)]

use ricemath_blackhole::binary;

/// The text that the example prints.
pub(crate) fn output() -> String {
    let (mass1_msun, mass2_msun) = (36.0, 29.0);
    let chirp_msun = binary::chirp_mass_msun(mass1_msun, mass2_msun).unwrap();
    let detector_msun = chirp_msun * (1.0 + 0.09);
    format!(
        "chirp mass of {mass1_msun} and {mass2_msun} solar masses: {chirp_msun:.3} solar masses\nmeasured at redshift 0.09: {detector_msun:.3} solar masses\n",
    )
}

#[cfg(not(test))]
fn main() {
    print!("{}", output());
}
