//! The program of the section Quick start of README.md.
#![expect(
    clippy::print_stdout,
    clippy::unwrap_used,
    reason = "example program shown in README"
)]

use ricemath_blackhole::kerr;

fn main() {
    let spin = 0.9;
    let radius = kerr::horizon_radius_rg(spin).unwrap();
    println!("horizon radius at spin {spin}: {radius:.4} rg");
}
