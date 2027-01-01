# Perl C-header coverage

The package now exports `settings_set_fraction($s, $key, $num, $den)` and
`settings_validate($s)`. Fraction assignment returns a changed copy; validation
returns true or raises the existing structured error.

Seven generated batch exports accept array references and return an array reference:
`batch_horizon_radius_rg`, `batch_isco_radius_rg`, `batch_photon_orbit_radius_rg`,
`batch_isco_efficiency`, `batch_orbital_frequency_hz_with`,
`batch_gw_frequency_hz_with`, and `batch_strain_amplitude_face_on_with`.
The three settings forms accept a final `{settings => $s}` option.

The existing scalar functions already supply the 45 scalar C `_with` forms through
the `settings` option. Their exact names are recorded in the language coverage table.
No duplicate scalar exports were added.

`perl/t/09-language-gaps.t` replays every available reference row for the seven
batch functions with relative tolerance `1e-6`, including the small gravitational
wave results. It also replays the integer fraction cases from `spec/config_cases.tsv`.
The tests check empty and unequal arrays, unchanged inputs, settings overrides,
and nonfinite inputs against scalar errors. Existing Perl tests replay the scalar
functions, their uncertain forms, settings text, and header coverage.

The 54 requested names leave the gap list, reducing it from 178 names to 124.
Other uncertain-form spelling gaps remain outside this packet. The Rust core and
C header are unchanged. The complete project gate is reserved for merge tests.
