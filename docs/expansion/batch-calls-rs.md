# Batch calls (Rust)

Module `batch`. Each call checks all lengths first (the first input slice sets the length), then runs the scalar kernel in chunks of at most 64 elements. No allocation; `no_std` stays; no `unsafe`.

## Signatures

- `pub fn horizon_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn isco_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn photon_orbit_radius_rg_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn isco_efficiency_batch(spin: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn orbital_frequency_hz_batch(settings: &Settings, mass_msun: &[f64], spin: &[f64], radius_rg: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn gw_frequency_hz_batch(settings: &Settings, orbital_period_yr: &[f64], redshift: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub fn strain_amplitude_face_on_batch(settings: &Settings, chirp_mass_msun: &[f64], gw_frequency_hz: &[f64], distance_mpc: &[f64], out: &mut [f64]) -> Result<(), BatchError>`
- `pub const fn batch_kernel() -> &'static str` returns `"scalar"`.
- `BatchError::{Length { argument, expected, found }, Element { index, error }}`.

## Accuracy

Bit-identical to the plain function for each element (tests/batch.rs compares `to_bits`).

## Left out

Functions of 4 or more inputs and the `_u` and `_propagate` forms. See docs/benchmarks.md for the choice. SIMD kernels: parts 2 to 4.
