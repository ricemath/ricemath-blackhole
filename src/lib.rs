//! Formulas of black hole theory with cited, settable constants and uncertainty.
//!
//! This library holds the short formulas of black hole theory that papers and simulations repeat: Kerr
//! radii, orbits and frequencies, thin disc and Bondi accretion, wind feedback and the subgrid rules of
//! simulations, tidal disruption scalings, binary evolution and gravitational-wave formulas, merger
//! remnants and ringdown, and the post-Newtonian terms of orbits near a black hole.
//!
//! Three rules make it different from code that is written again for each paper:
//!
//! 1. A function holds only the form of a formula. Each number that a paper measured, fitted or chose is a
//!    setting with a citation, and the caller can change it.
//! 2. Each number is measured (a value and a standard deviation) or exact, and each result can carry its
//!    standard deviation.
//! 3. The library is `no_std`, does not allocate memory and has two dependencies: `libm` for elementary
//!    functions and `ricemath-core` for shared measured and uncertainty types, errors and fractions.
//!
//! The `_f32` forms take `f32`. The `_ratio` forms take integers and exact ratios ([`ExactNumber`]).
//!
//! To build without the standard library, add the crate with `default-features = false`:
//!
//! ```toml
//! [dependencies]
//! ricemath-blackhole = { version = "0.1", default-features = false }
//! ```
//!
//! The features you can select are:
//!
//! - `std`: on by default. It adds `std::error::Error` for the error types; the mathematics is the same without it.
//! - `simd`: off by default. It adds AVX2 and NEON kernels for two batch calls; the results have the same bits as the scalar functions.
//!
//! Status: in development. The first functions are not yet in this version.
#![cfg_attr(not(feature = "std"), no_std)]
#![cfg_attr(not(feature = "simd"), forbid(unsafe_code))]
#![cfg_attr(feature = "simd", deny(unsafe_code))]

// All transcendental mathematics of this library goes through `libm`.
use libm as _;

pub mod accretion;
pub mod batch;
pub mod binary;
mod config;
mod error;
pub mod exact;
pub mod gw;
pub mod kerr;
mod number;
/// Post-Newtonian terms of orbits near a black hole: Kepler's equation, sky position, radial velocity,
/// precession, redshift and the Roemer and Shapiro delays.
pub mod orbit;
/// Merger remnants and ringdown: final spin, final mass, recoil speed and quasinormal modes.
pub mod remnant;
mod settings;
#[cfg(feature = "simd")]
#[cfg_attr(
    any(target_arch = "x86_64", target_arch = "aarch64"),
    expect(
        unsafe_code,
        reason = "SIMD kernels: std::arch intrinsics, scalar kernels are the reference"
    )
)]
mod simd;
pub mod subgrid;
pub mod tde;
mod uncertain;
pub mod winds;

pub use batch::BatchError;
pub use config::{ConfigError, ConfigErrorKind};
pub use error::Error;
pub use exact::fraction_f32;
pub use number::ExactNumber;
pub use settings::{
    Constants, DensityBoost, EccentricMergerTime, QuasinormalMode, RadiatedEnergy, Recoil,
    RemnantSpin, SettingInfo, Settings, ThermalFeedback, named_set_value,
};
pub use uncertain::{
    Budget, Field, Fraction, Measured, Propagated, Unavailable, Uncertain, UncertainError, Warning,
    WarningKind, linear_from_log10, log10_from_linear,
};
