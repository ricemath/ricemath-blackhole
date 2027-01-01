# Fortran batch calls

The generated module `ricemath_blackhole` now exports these subroutines:

```fortran
call batch_horizon_radius_rg(spin, out, stat, errmsg)
call batch_isco_radius_rg(spin, out, stat, errmsg)
call batch_photon_orbit_radius_rg(spin, out, stat, errmsg)
call batch_isco_efficiency(spin, out, stat, errmsg)
call batch_orbital_frequency_hz_with(mass_msun, spin, radius_rg, out, settings, stat, errmsg)
call batch_gw_frequency_hz_with(orbital_period_yr, redshift, out, settings, stat, errmsg)
call batch_strain_amplitude_face_on_with(chirp_mass_msun, gw_frequency_hz, distance_mpc, out, settings, stat, errmsg)
```

Inputs and `out` are rank-one `real(dp)` arrays of equal length. `out` is supplied by the caller.
`settings`, `stat`, and `errmsg` are optional. Settings default to the package settings.
Shape checks occur before any C call and leave outputs unchanged on failure.
Invalid elements receive NaN while valid elements are evaluated, and the first error is reported.

`fortran/test/test_batch.f90` replays 262 existing generated rows from `tests/data/kerr.tsv`
and `tests/data/binary.tsv`, requiring relative error at most `1e-12`. The measured maximum
relative error was `5.91456e-15`. Each batch result also equals its scalar result.
The tests cover empty and strided arrays, unequal lengths, invalid elements, explicit and
package settings, and uninitialized settings. The tests pass with bounds checking enabled.
`test_coverage` checks all 253 C declarations and rejects a missing batch wrapper.

The wrappers call the existing C library; no numerical formula or C export changed.
No uncertain batch API is added because the C header has no such export.
The full project gate is reserved for merge testing in this task's execution environment.
