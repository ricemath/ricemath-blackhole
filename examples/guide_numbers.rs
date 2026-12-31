//! The example of docs/guide/numbers-with-an-uncertainty.md.


use core::fmt::Write;
use ricemath_blackhole::{Measured, Settings, kerr};

/// The text that the example prints.
///
/// # Errors
/// Returns an error if a library call rejects the example inputs.
pub(crate) fn output() -> Result<String, Box<dyn std::error::Error>> {
    let plain = kerr::gravitational_radius(10.0)?;
    let mass = Measured::new(10.0, 0.5)?;
    let u = kerr::gravitational_radius_u(&Settings::DEFAULT, mass)?;
    let exact = kerr::gravitational_radius_u(&Settings::DEFAULT, Measured::exact(10.0))?;
    let mut text = format!(
        "plain: {plain:.3}\nuncertain: {:.3} +/- {:.3}\nexact mass: {:.3} +/- {:.3}\nwarning: {:?}\n",
        u.value, u.std_dev, exact.value, exact.std_dev, u.warning
    );
    // A spin close to the limit of 1 gives a warning.
    let spin = Measured::new(0.99, 0.01)?;
    let w = kerr::isco_radius_rg_u(spin)?;
    let _ = writeln!(text, "near the limit: {w}");
    // Linked inputs: the mass and the radius move together.
    let (values, std_devs) = ([10.0, 0.5, 6.0], [1.0, 0.05, 0.3]);
    let link = [[1.0, 0.0, 0.5], [0.0, 1.0, 0.0], [0.5, 0.0, 1.0]];
    let free =
        kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, None)?;
    let tied =
        kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, Some(&link))
            ?;
    let _ = write!(
        text,
        "independent: {:.3} +/- {:.3}\ncorrelated: {:.3} +/- {:.3}\n",
        free.output.value, free.output.std_dev, tied.output.value, tied.output.std_dev
    );
    Ok(text)
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn std::error::Error>> {
    use std::io::Write;
    std::io::stdout().lock().write_all(output()?.as_bytes())?;
    Ok(())
}
