//! Example 1 of docs/pages/examples.md: the size of a black hole.
#![cfg_attr(
    not(test),
    expect(
        clippy::print_stdout,
        clippy::unwrap_used,
        reason = "an example prints and unwraps to stay short"
    )
)]

use ricemath_blackhole::kerr;

/// The text that the example prints.
pub(crate) fn output() -> String {
    let mass_msun = 4.3e6;
    let rg_m = kerr::gravitational_radius(mass_msun).unwrap();
    let horizon_rg = kerr::horizon_radius_rg(0.9).unwrap();
    format!(
        "gravitational radius of {mass_msun:e} solar masses: {:.4e} m\nhorizon radius at spin 0.9: {:.4e} m\n",
        rg_m,
        horizon_rg * rg_m
    )
}

#[cfg(not(test))]
fn main() {
    print!("{}", output());
}
