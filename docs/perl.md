# Perl package Math::RiceMath::Blackhole

The package is in `perl/`. It is a thin layer over the C library (`capi/`): FFI::Platypus calls the
`rm_blackhole_*` exports, so a Perl result has the same bits as the Rust result. The user page is `perl/README.md`.

- Functions: one Perl function for each Rust function, named `<module>_<function>`. `tools/gen_perl.py` writes
  `perl/lib/Math/RiceMath/Blackhole/Functions.pm` and the function list of `perl/README.md` from the C header; the
  gate runs it with `--check`.
- Errors: the class `Math::RiceMath::Blackhole::Error` with `kind`, `argument`, `reason` and `line`.
- Uncertainty: the option `std_dev` gives a `Math::RiceMath::Blackhole::Uncertain` (`value`, `std_dev`,
  `warning`); the option `correlation` uses the `_propagate` form and adds `gradient`.
- Settings: a block of bytes of the C library. The C library parses all text; Perl opens the file that
  `RICEMATH_CONFIG` names and reads the variables `RICEMATH_BLACKHOLE_*`.
- Library file: `PERLRMATHBLACKHOLE_LIB`, optional `Alien::RiceMath`, system folders through `FFI::CheckLib`,
  then `target/release` and `target/debug`. Install with `cpanm Math::RiceMath::Blackhole`; get the C library
  from the C release archive or build `ricemath-blackhole-capi` (see `perl/README.md`).
- Tests: `tools/perl_test.sh` (the gate runs it) runs perltidy, perlcritic, a build with `Makefile.PL` and `prove`.
  `perl/t/01-reference.t` replays `tests/data/*.tsv`; `perl/t/04-settings.t` replays `spec/config_cases.tsv`;
  `perl/t/05-coverage.t` reads the C header and fails when a function or form is missing; `perl/t/06-readme.t`
  runs the example of the user page.
