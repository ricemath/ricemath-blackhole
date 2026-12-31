//! Example 1 of docs/pages/examples.md: the size of a black hole.
use ricemath_blackhole::kerr;

/// The text that the example prints.
pub(crate) fn output() -> Result<String, ricemath_blackhole::Error> {
    let mass_msun = 4.3e6;
    let rg_m = kerr::gravitational_radius(mass_msun)?;
    let horizon_rg = kerr::horizon_radius_rg(0.9)?;
    Ok(format!(
        "gravitational radius of {mass_msun:e} solar masses: {:.4e} m\nhorizon radius at spin 0.9: {:.4e} m\n",
        rg_m,
        horizon_rg * rg_m
    ))
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn core::error::Error>> {
    std::io::Write::write_all(&mut std::io::stdout(), output()?.as_bytes())?;
    Ok(())
}
