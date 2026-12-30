# Java package com.ricemath.blackhole

The package is in `java/`. It is a thin layer over the C library (`capi/`) with the Foreign Function and Memory
API (Java 22 or later, no dependency). The user page is `java/README.md`.

- Functions: `Blackhole.<module>_<function>`, written by `tools/gen_java.py` from
  `capi/include/ricemath_blackhole.h` into `java/generated/`. The forms `_u` and `_propagate` have the rules of
  `spec/uncertainty.md`. The user page ends with a list of the functions, also written by the generator.
- Settings: `Settings` holds the settings block of the C library. The C library parses all text.
- Errors: `BlackholeException` with `kind`, `argument`, `reason`, `status` and `line`.
- C library: the system property `ricemath.blackhole.lib` names the file. It is a property, not a variable,
  because the variables with the prefix `RICEMATH_BLACKHOLE_` are settings.
- Tests: `tools/java_test.sh` runs javac (`-Xlint:all -Werror`), javadoc (doclint) and the test programs in
  `java/test/`: replay of `tests/data`, one invalid input for each function, the cases of
  `spec/config_cases.tsv`, a coverage test that reads the C header, four threads and the example of the page.
  A missing Java tool stops the gate.
