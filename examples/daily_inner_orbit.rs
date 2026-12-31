//! Example 2 of docs/pages/examples.md: the innermost stable orbit of a spinning black hole.
use ricemath_blackhole::kerr;

/// The text that the example prints.
pub(crate) fn output() -> Result<String, ricemath_blackhole::Error> {
    let mass_msun = 10.0;
    let spin = 0.9;
    let isco_rg = kerr::isco_radius_rg(spin)?;
    let efficiency = kerr::isco_efficiency(spin)?;
    let frequency_hz = kerr::orbital_frequency_hz(mass_msun, spin, isco_rg)?;
    Ok(format!(
        "isco radius at spin {spin}: {isco_rg:.4} rg\nefficiency: {:.2} %\norbital frequency at the isco of {mass_msun} solar masses: {frequency_hz:.1} Hz\n",
        efficiency * 100.0
    ))
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn core::error::Error>> {
    std::io::Write::write_all(&mut std::io::stdout(), output()?.as_bytes())?;
    Ok(())
}
