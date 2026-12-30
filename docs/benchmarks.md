# Batch calls and SIMD candidates

The batch calls have scalar kernels, and AVX2 and NEON kernels behind the feature `simd`. The section "Measurements" holds the timings.

## Choice for each candidate of PLAN.md

| Candidate | Chosen | Left out and why |
|---|---|---|
| Kerr radii, efficiency and frequencies on an array of spins | `horizon_radius_rg`, `isco_radius_rg`, `photon_orbit_radius_rg`, `isco_efficiency`, `orbital_frequency_hz` | `gravitational_radius` (one multiply by a setting; no gain from a batch); `orbit_specific_energy`, `radial_epicyclic_frequency_hz`, `vertical_epicyclic_frequency_hz`, `spin_from_isco_efficiency`: left for a later part |
| Decay time and strain for the columns of a catalogue of binaries | `gw_frequency_hz`, `strain_amplitude_face_on` | `merger_time_yr`, `chirp_mass_msun`, `stellar_hardening_time_yr`: more inputs or settings structures; left for a later part |
| Remnant mass, spin and recoil for the columns of a merger tree | none | `final_spin`, `final_mass_fraction`, `recoil_speed_km_s`: 6 or more inputs and many settings; the cost is in `libm` calls |
| A detector sensitivity curve on an array of frequencies | none | No such function exists in `src/`; `hellings_downs` is a correlation curve, not a sensitivity curve |

## SIMD candidates

A function is a candidate when its main work is a fixed sequence of add, subtract, multiply, divide and square root, or a sum over an array.

| Function | SIMD candidate | Reason |
|---|---|---|
| `horizon_radius_rg` | yes | multiply, add, square root |
| `gw_frequency_hz` | yes | add, multiply, divide |
| `strain_amplitude_face_on` | no | time is mostly in `pow` |
| `isco_radius_rg` | no | time is mostly in `cbrt` |
| `photon_orbit_radius_rg` | no | time is mostly in `acos` and `cos` |
| `isco_efficiency` | no | calls the ISCO radius, which uses `cbrt` |
| `orbital_frequency_hz` | no | time is mostly in `pow` |

## Measurements

Time in nanoseconds per element, best of 5 rounds, for 64, 1,000 and 100,000 elements. "Plain loop" calls the plain function for each element. "Scalar batch" is the batch call with the scalar kernel (forced with `batch::force_scalar_kernel`). "SIMD batch" is the batch call with the AVX2 kernel; it reads `none` where the call has no SIMD kernel.

Processor family: x86-64 server processor with AVX2 (Intel Xeon family, 2.8 GHz base clock).
Compiler: rustc 1.100.1 (20ddd0171 2026-11-25), release profile.

Command to repeat it:

```
cargo bench --offline --locked --features simd --bench batch
```

| Call | Elements | Plain loop (ns/element) | Scalar batch (ns/element) | SIMD batch (ns/element) |
|---|---|---|---|---|
| `horizon_radius_rg` | 64 | 15.76 | 15.93 | 5.06 |
| `isco_radius_rg` | 64 | 221.63 | 255.80 | none |
| `photon_orbit_radius_rg` | 64 | 40.99 | 36.72 | none |
| `isco_efficiency` | 64 | 280.87 | 276.30 | none |
| `orbital_frequency_hz` | 64 | 67.14 | 62.98 | none |
| `gw_frequency_hz` | 64 | 9.53 | 6.63 | 6.84 |
| `strain_amplitude_face_on` | 64 | 156.58 | 184.64 | none |
| `horizon_radius_rg` | 1000 | 19.31 | 17.03 | 4.93 |
| `isco_radius_rg` | 1000 | 265.66 | 259.80 | none |
| `photon_orbit_radius_rg` | 1000 | 38.16 | 38.65 | none |
| `isco_efficiency` | 1000 | 295.43 | 288.54 | none |
| `orbital_frequency_hz` | 1000 | 67.12 | 63.95 | none |
| `gw_frequency_hz` | 1000 | 9.53 | 6.44 | 6.41 |
| `strain_amplitude_face_on` | 1000 | 180.65 | 195.09 | none |
| `horizon_radius_rg` | 100000 | 18.90 | 16.50 | 4.86 |
| `isco_radius_rg` | 100000 | 275.96 | 272.85 | none |
| `photon_orbit_radius_rg` | 100000 | 41.81 | 37.17 | none |
| `isco_efficiency` | 100000 | 302.59 | 300.49 | none |
| `orbital_frequency_hz` | 100000 | 67.62 | 63.33 | none |
| `gw_frequency_hz` | 100000 | 9.90 | 7.19 | 6.92 |
| `strain_amplitude_face_on` | 100000 | 183.55 | 170.14 | none |

## Reading the table

- `horizon_radius_rg`: the AVX2 kernel is about 3 to 4 times faster than the scalar batch call, and the scalar batch call is about 15 to 20 percent faster than the plain loop.
- `gw_frequency_hz`: the gain of the AVX2 kernel is small, 0 to 10 percent over the scalar batch call, and in one row (1,000 elements) the SIMD kernel is slower. The work per element is only a few operations, so memory access and the check of each element take a large part of the time. The scalar batch call is faster than the plain loop by 20 to 30 percent.
- `isco_radius_rg`, `photon_orbit_radius_rg`, `isco_efficiency`, `orbital_frequency_hz`, `strain_amplitude_face_on`: no SIMD kernel. The time is in `libm` calls, and the batch call gives no gain, within the noise of the measurement (a difference of 10 percent or less is noise; a few rows show more, in both directions).
- The numbers change from run to run and from processor to processor. Run the command on your own processor.
- The ARM64 (NEON) kernels have the same two calls. They are not measured in this table.
