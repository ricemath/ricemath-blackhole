# C library

See [the C guide](../docs/c-api.md) for building, linking, settings and errors.

## Number types

The plain calls take and return `double`. The suffix `_f32` takes and returns `float`;
calculation uses `double` and the result rounds once. A result outside the finite range
of `float` gives an error and leaves the output unchanged.

The suffix `_ratio` takes `rm_ratio { int64_t num; int64_t den; }` for each real input.
A zero denominator gives an error. Negative denominators are normalized. The shared
[number-form list](../docs/number-forms.tsv) marks every current scalar ratio result as rounded,
so these calls return `double`. An exact result, when a row specifies one, returns
`rm_ratio`; a reduced numerator or denominator outside `int64_t` gives an error.

The suffix `_i64` takes `int64_t` for each real input and has the same result type as
`_ratio`. It is necessary because C changes an `int64_t` to `double` with no message,
even above 2^53. An `int32_t` goes into `_i64` with no loss. Rounded forms refuse an
integer that `double` cannot represent, including 2^53 + 1. This also applies to a ratio
whose reduced denominator is one. Other ratios round once to `double`.

```c
float single;
double ratio, integer;
rm_ratio spin = {0, 1};
rm_blackhole_kerr_horizon_radius_rg_f32(0.0f, &single, NULL);
rm_blackhole_kerr_horizon_radius_rg_ratio(spin, &ratio, NULL);
rm_blackhole_kerr_horizon_radius_rg_i64(0, &integer, NULL);
/* Each call returns status 0. Each output is 2.0. */
```

Settings and mode keys keep their existing types. Add the suffix after `_with` for a
call with settings, for example `rm_blackhole_kerr_gravitational_radius_with_f32`.
These calls allocate no memory; their output and error-pointer rules are those of the
plain calls.

The list marks batch calls with `-`: their present C binding carries arrays of
`double`, with no caller work memory for conversions, so no additional number forms
are exported. `exact::fraction` has no C form: the C binding accepts fractions through
`rm_ratio` instead. `settings::named_set_value` returns a measured structure;
`uncertain::linear_from_log10` and `uncertain::log10_from_linear` operate on measured
structures. Their additional forms are absent in the list and in C.
