# C calls of kerr, accretion, winds, subgrid

New exports (header `capi/include/ricemath_blackhole.h`): 28 plain calls and 20 `_with` calls, named
`rm_blackhole_<module>_<function>` and `..._with`. Arguments: the inputs as `double` (units in the names,
as in Rust), then `double* out` and `rm_blackhole_detail* detail`. The `_with` form takes the settings block first.
Two macros (`plain_fn!`, `with_fn!`) write the exports; `tools/gen_capi.py` reads their lines.
Calibration sets are chosen in the settings block by key (`rm_blackhole_settings_set_named`); a wrong key gives
`RM_BLACKHOLE_CONFIG_UNKNOWN_SET`. These modules have no enum argument and no slice argument.

Tests: `capi/tests/module_calls.rs` replays tests/data/{kerr,accretion,winds}.tsv through the C calls with the
bits of the Rust calls; each function has an invalid input; a changed setting changes each `_with` result as in
Rust; the header test lists each public plain and `_with` function.

Left out: the `_u` forms (a `Measured` for each input) and the `_propagate` forms (arrays, matrix). They need
struct and array arguments and belong to a later task.
