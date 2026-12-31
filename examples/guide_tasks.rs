//! The examples of the pages in docs/guide/. Each region between `begin:` and `end:` is the
//! Rust block of one page. A local `println!` collects the text, so the test can compare the
//! output block of the page with it.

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

use core::fmt::Write;

/// Horizon radius of a spinning black hole.
pub(crate) fn horizon_radius(out: &mut String) {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*).unwrap() };
    }
    // begin: horizon_radius
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1
    let radius = kerr::horizon_radius_rg(spin).unwrap(); // in G M / c^2
    println!("horizon radius: {radius:.4} rg");
    // end: horizon_radius
}

/// ISCO radius and efficiency.
pub(crate) fn isco(out: &mut String) {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*).unwrap() };
    }
    // begin: isco
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1 (negative: retrograde orbit)
    let radius = kerr::isco_radius_rg(spin).unwrap(); // in G M / c^2
    let efficiency = kerr::isco_efficiency(spin).unwrap(); // no unit
    println!("isco radius: {radius:.4} rg");
    println!("efficiency: {efficiency:.4}");
    // end: isco
}

/// Gravitational radius of a mass.
pub(crate) fn gravitational_radius(out: &mut String) {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*).unwrap() };
    }
    // begin: gravitational_radius
    use ricemath_blackhole::kerr;

    let mass_msun = 10.0; // solar masses, greater than 0
    let radius = kerr::gravitational_radius(mass_msun).unwrap(); // in metres
    println!("gravitational radius: {radius:.2} m");
    // end: gravitational_radius
}

/// Eddington luminosity.
pub(crate) fn eddington(out: &mut String) {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*).unwrap() };
    }
    // begin: eddington
    use ricemath_blackhole::accretion;

    let mass_msun = 10.0; // solar masses, greater than 0
    let luminosity = accretion::eddington_luminosity_erg_s(mass_msun).unwrap(); // in erg/s
    println!("eddington luminosity: {luminosity:.4e} erg/s");
    // end: eddington
}

/// Chirp mass of a binary.
pub(crate) fn chirp_mass(out: &mut String) {
    macro_rules! println {
        ($($t:tt)*) => { writeln!(out, $($t)*).unwrap() };
    }
    // begin: chirp_mass
    use ricemath_blackhole::binary;

    let (mass1_msun, mass2_msun) = (30.0, 20.0); // solar masses, each greater than 0
    let chirp = binary::chirp_mass_msun(mass1_msun, mass2_msun).unwrap(); // in solar masses
    println!("chirp mass: {chirp:.4} msun");
    // end: chirp_mass
}

/// The text of all pages, in the order of the list in the test.
#[cfg_attr(
    test,
    expect(
        dead_code,
        reason = "the test module uses the functions, not main"
    )
)]
fn main() {
    let mut out = String::new();
    horizon_radius(&mut out);
    isco(&mut out);
    gravitational_radius(&mut out);
    eddington(&mut out);
    chirp_mass(&mut out);
    print!("{out}");
}
