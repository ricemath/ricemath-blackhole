//! The examples of the pages in docs/guide/. Each region between `begin:` and `end:` is the
//! Rust block of one page. A local `println!` collects the text, so the test can compare the
//! output block of the page with it.

use core::fmt::Write;
use std::io::Write as _;

/// Horizon radius of a spinning black hole.
pub(crate) fn horizon_radius(out: &mut String) -> Result<(), Box<dyn core::error::Error>> {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*)? };
    }
    // begin: horizon_radius
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1
    let radius = kerr::horizon_radius_rg(spin)?; // in G M / c^2
    println!("horizon radius: {radius:.4} rg");
    // end: horizon_radius
    Ok(())
}

/// ISCO radius and efficiency.
pub(crate) fn isco(out: &mut String) -> Result<(), Box<dyn core::error::Error>> {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*)? };
    }
    // begin: isco
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1 (negative: retrograde orbit)
    let radius = kerr::isco_radius_rg(spin)?; // in G M / c^2
    let efficiency = kerr::isco_efficiency(spin)?; // no unit
    println!("isco radius: {radius:.4} rg");
    println!("efficiency: {efficiency:.4}");
    // end: isco
    Ok(())
}

/// Gravitational radius of a mass.
pub(crate) fn gravitational_radius(out: &mut String) -> Result<(), Box<dyn core::error::Error>> {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*)? };
    }
    // begin: gravitational_radius
    use ricemath_blackhole::kerr;

    let mass_msun = 10.0; // solar masses, greater than 0
    let radius = kerr::gravitational_radius(mass_msun)?; // in metres
    println!("gravitational radius: {radius:.2} m");
    // end: gravitational_radius
    Ok(())
}

/// Eddington luminosity.
pub(crate) fn eddington(out: &mut String) -> Result<(), Box<dyn core::error::Error>> {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*)? };
    }
    // begin: eddington
    use ricemath_blackhole::accretion;

    let mass_msun = 10.0; // solar masses, greater than 0
    let luminosity = accretion::eddington_luminosity_erg_s(mass_msun)?; // in erg/s
    println!("eddington luminosity: {luminosity:.4e} erg/s");
    // end: eddington
    Ok(())
}

/// Chirp mass of a binary.
pub(crate) fn chirp_mass(out: &mut String) -> Result<(), Box<dyn core::error::Error>> {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*)? };
    }
    // begin: chirp_mass
    use ricemath_blackhole::binary;

    let (mass1_msun, mass2_msun) = (30.0, 20.0); // solar masses, each greater than 0
    let chirp = binary::chirp_mass_msun(mass1_msun, mass2_msun)?; // in solar masses
    println!("chirp mass: {chirp:.4} msun");
    // end: chirp_mass
    Ok(())
}

/// The text of all pages, in the order of the list in the test.
pub(crate) fn main() -> Result<(), Box<dyn core::error::Error>> {
    let mut out = String::new();
    horizon_radius(&mut out)?;
    isco(&mut out)?;
    gravitational_radius(&mut out)?;
    eddington(&mut out)?;
    chirp_mass(&mut out)?;
    std::io::stdout().write_all(out.as_bytes())?;
    Ok(())
}
