//! The program of the section Quick start of README.md.

use std::io::Write;

use ricemath_blackhole::kerr;

fn main() -> Result<(), Box<dyn core::error::Error>> {
    let spin = 0.9;
    let radius = kerr::horizon_radius_rg(spin)?;
    writeln!(
        std::io::stdout(),
        "horizon radius at spin {spin}: {radius:.4} rg"
    )?;
    Ok(())
}
