# Examples from daily work

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Each example is a complete program in `examples/`. The text block under it is the output of the program. A test of the repository runs each program and compares the output with this page.

## 1. How big is the black hole at the centre of our galaxy?

You know the mass: 4.3 million solar masses (`mass_msun`). One gravitational radius is `G M / c^2`. `gravitational_radius` gives it in metres. `horizon_radius_rg` gives the horizon in units of that radius, for a spin of 0.9 (no unit). The program turns it into metres.

Program `examples/daily_ring_size.rs`:

```rust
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
```

Output:

```text
gravitational radius of 4.3e6 solar masses: 6.3495e9 m
horizon radius at spin 0.9: 9.1172e9 m
```

## 2. Where does gas fall in, and how fast does it circle?

A black hole of 10 solar masses spins at 0.9 (no unit). `isco_radius_rg` gives the innermost stable circular orbit in gravitational radii. `isco_efficiency` gives the part of the rest mass that leaves as light (a fraction, shown as a percent). `orbital_frequency_hz` gives the orbit frequency in hertz.

Program `examples/daily_inner_orbit.rs`:

```rust
//! Example 2 of docs/pages/examples.md: the innermost stable orbit of a spinning black hole.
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
    let mass_msun = 10.0;
    let spin = 0.9;
    let isco_rg = kerr::isco_radius_rg(spin).unwrap();
    let efficiency = kerr::isco_efficiency(spin).unwrap();
    let frequency_hz = kerr::orbital_frequency_hz(mass_msun, spin, isco_rg).unwrap();
    format!(
        "isco radius at spin {spin}: {isco_rg:.4} rg\nefficiency: {:.2} %\norbital frequency at the isco of {mass_msun} solar masses: {frequency_hz:.1} Hz\n",
        efficiency * 100.0
    )
}

#[cfg(not(test))]
fn main() {
    print!("{}", output());
}
```

Output:

```text
isco radius at spin 0.9: 2.3209 rg
efficiency: 15.58 %
orbital frequency at the isco of 10 solar masses: 728.5 Hz
```

## 3. What chirp mass does a merging pair have?

Two black holes of 36 and 29 solar masses merge. `chirp_mass_msun` gives the mass that sets the shape of the gravitational wave signal, in solar masses. A detector sees this mass times (1 + z) for a source at redshift z (no unit); the program uses z = 0.09.

Program `examples/daily_chirp_mass.rs`:

```rust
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
```

Output:

```text
chirp mass of 36 and 29 solar masses: 28.096 solar masses
measured at redshift 0.09: 30.624 solar masses
```

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
