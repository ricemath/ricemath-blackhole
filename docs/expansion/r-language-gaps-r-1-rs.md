# R language coverage: batch operations and validation

New R signature: `settings_validate(settings = NULL)` returns invisible `TRUE` after the
C validator succeeds, or signals `ricemath_blackhole_error`. It accepts package defaults,
a settings object, or a named list of setting replacements. The caller's object is unchanged.

The seven batch operations use the existing R vector functions named in
`docs/language-coverage.md` and `r/README.md`. No duplicate batch functions were added.

Validation: the seven vector operations replay their generated `tests/data/` rows within
the existing relative tolerance of `1e-6`; vector results are bit-identical to the scalar
calls. The replay also checks empty vectors, invalid elements and explicit settings.
Config-case replay validates each resulting settings object without mutation, and a
nonfinite numeric field produces the C validator's error. The R config, function,
settings and README tests passed against Rust-generated result bits.

No numerical formula, Rust result, C header or remaining language gap was changed.
The full project gate is reserved for merge testing and was not run in this session.
