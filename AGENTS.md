# Repository rules

Read README.md and PLAN.md first. CLAUDE.md points here.
Keep the crate `no_std`. Licence: MIT OR Apache-2.0.
Copyright (c) 2026 Kevin J. Rice. Do not change the licence text.
Read only sources recorded in PROVENANCE.md; record each new source before using it (see the section Sources).
Do not read, download, run or copy Numerical Recipes, GSL or other GPL/LGPL code.
Write Rust code from the mathematics; never port upstream code.
Never type fixture values: generate them with tools/oracle/ generators.
A citation has a source, locator and read value (direct, via or none).
Write `missing` for any locator that was not read.
A row names its files and starts with a failing Rust test; keep changes scoped.
New files belong in folders. Use Rust tests; this crate has no pytest tests.
Generated reports go in docs/ (for example docs/validation-report.json), never the root.
Code and comments contain no private paths, hosts, secrets or development branches.
Do not publish or push. Keep tools/gate.sh green; its final line is GATE GREEN.
Run builds with nice -n 10 and cargo -j 2, --offline and --locked.
Run no other project's tests. Pin every CI action by its full commit hash.

## Lint

The crate has lint standard v1 (tools/lint/: clippy.toml, ruff.toml, check_lints.py, baseline.txt, ruff-baseline.toml).
New code has no `[i]` index, unwrap, panic or `#[allow]` in src/. An exception is an `expect` with a reason,
and its line is in tools/lint/baseline.txt (`python3 -I tools/lint/check_lints.py --write`).
A new Python file has no ruff finding.

## Sources

Owner decision of 2026-12-25. Use only public academic papers, government publications, and open source works whose licence fits MIT OR Apache-2.0. Do not read or use a paid standard (ISO, IEC, ASTM and others), a draft or a copy of one, or code with a licence that conflicts with MIT or Apache-2.0. Trace each formula and number to a source that was read; a number from memory is not a source. A free paper gives us the formula, not the right to copy its text, tables or figures.

A function whose only named source is a paid standard stays in the gap list (`docs/missing-citations.txt`) with the reason "only a paid standard; closed by the owner's decision of 2026-12-25". A comment with the same words stands beside its code, and the function is not extended. Write "the formula is published in ...", never that a paper makes a work public domain.

## Rules of this library

These rules go before the rules above when the two differ.

Read spec/settings.md, spec/uncertainty.md and spec/exact.md before the first change. Do not change these three files.
An exact number is a fraction of two integers (`exact::ratio`) and never rounded decimal text; `tools/check_exact_numbers.py` stops the gate on each other decimal literal in src/.
`f64` only. All transcendental mathematics goes through `libm`. No other dependency. Owner exception 2026-12-25: the library may also depend on the shared number crate (alias `num_core`): the checked copy in `vendor/generated/num-core/`, written only by the factory import step, with `[patch.crates-io]` until version 0.1.3 is published, then its registry version. No other dependency.
No memory allocation: the caller gives the work memory. No file, network, clock or environment access.
Without the feature `simd` the crate has `forbid(unsafe_code)`. The only `unsafe_code` exception is `mod simd;` in src/lib.rs (feature `simd`); each `unsafe` block has a SAFETY comment (tests/unsafe_policy.rs).
A function holds the form of a formula. A number that a paper measured, fitted or chose is never in the
code of a function: it is a field of `Settings` or a coefficient of a calibration set, with its citation.
Units: an argument with no unit in its name is SI or has no dimension. Each other unit is in the name
(`mass_msun`, `luminosity_erg_s`, `fwhm_km_s`, `radius_kpc`, `wavelength_angstrom`, `time_yr`).
`log_` before a quantity in a name means log10 of it.
Each function has the forms of spec/uncertainty.md section 2. A doc comment shows the plain call first.
Calibration sets: follow spec/calibrations/README.md. Ship a set only when your reading of its source is
equal to the planner record. Never write a constant of a paper from memory.
Write neutral words about sources. Never write that a paper has an error; write the two readings.
Each field of `Settings` has a line in spec/settings.tsv. Each coefficient of a shipped calibration set has
a line in spec/calibrations/shipped.tsv. tests/settings_data.rs compares these files with the code.
A function specification is spec/functions/<name>.yaml with the keys name, signature, formula, units, range,
errors, settings, derivatives and citation. Other data files in spec/ end in .tsv or .md, never in .yaml.

## Number forms

Each public function with real numbers has the forms `name` (`f64`), `name_f32`, `name_u` (measured numbers) and `name_ratio`
(integers of 32 and 64 bits and exact ratios). `tools/gen_number_forms.py --write MODULE` writes `name_f32` and `name_ratio` to
src/generated/ and the list to docs/number-forms/MODULE.tsv. Edit only the columns formula, example and reason of that list. Never
edit a generated file. When you change a public function, run `--write` for its module, then `--join` when
docs/number-forms.tsv exists.
A fetched document goes to docs/sources/ and is never in the package. Copy no sentence and no whole table.
A new public function comes with its entry in `docs/bibliography/functions.toml` and its section in `docs/methods/<module>.md`
(or a line in `docs/missing-citations.txt`, never a new name in `docs/bibliography/first-gaps.txt`). `tools/bibliography.py --write`
writes the generated parts; `--check` is part of the gate. The form is in `docs/bibliography/README.md`.
User documentation: docs/pages/functions.md, docs/pages/settings.md and docs/pages/calibrations.md.
A task writes docs/expansion/<topic>-rs.md: its new signatures, the measured accuracy, what it left out.
README.md is for users of the library: plain words, examples that run, nothing about the development work.

## The C library (capi/)

`capi/` is the workspace member `ricemath-blackhole-capi` (`publish = false`). It is the only place with `unsafe` code:
only at the C boundary, and each `unsafe` block or function has a `// SAFETY:` comment. The root crate keeps
`forbid(unsafe_code)` except for the SIMD module (feature `simd`). Each export is `rm_blackhole_<name>`, returns an `int32_t` status (0 is success), allocates
nothing, has no thread-local state, lets no panic through, and leaves its outputs unchanged after an error.
`tools/gen_capi.py` writes `capi/include/ricemath_blackhole.h` from the exports; the gate fails when the header differs.

## The WebAssembly build (wasm/)

`wasm/` is the workspace member `ricemath-blackhole-wasm` (`publish = false`) for `wasm32-unknown-unknown`, with named
exports `rmw_<name>` and no wasm-bindgen. Its `unsafe` code is only the copy of bytes in `wasm/src/lib.rs` (`read_bytes`,
`write_bytes`) and the block allocator; each `unsafe` block has a `// SAFETY:` comment. A pointer is a number that must
lie inside a block of `rmw_alloc`; a wrong pointer or length gives a status and never a trap.
`tools/gen_wasm.py` writes `wasm/src/generated.rs` from `capi/`; the gate fails when the file differs. `wasm/build.sh`
builds the file, which is never in git. The gate builds it and `tools/wasm_replay.mjs` replays the reference files.

## The JavaScript package (wasm/js/)

`wasm/js/` is the package `@ricemath/blackhole`; only the npm tag workflow publishes it. `tools/gen_js.py` writes
`wasm/js/functions.js` and `wasm/js/index.d.ts` from `wasm/src/generated.rs`; the gate fails when they differ.
`load()` reads the bundled WebAssembly file (Node) or fetches it (browser); explicit bytes also work. The gate runs `tsc --strict` on `index.d.ts` and `test/api.test.js`,
runs `test/run.mjs` (tests, names against the Rust functions, the example of `wasm/js/README.md`).

## The Fortran package (fortran/)

`fortran/` is the fpm package `ricemath_blackhole` (module `ricemath_blackhole`, `iso_c_binding` over `capi/`; never published).
`tools/gen_fortran.py` writes `fortran/src/generated/*.f90` and the function list of `fortran/README.md` from
`capi/include/ricemath_blackhole.h`; the gate fails when they differ. The gate builds with
`-std=f2018 -Wall -Wextra -Werror`, runs `fpm test` (replay of `tests/data`, `spec/config_cases.tsv`, invalid inputs,
header coverage) and compares the example of `fortran/README.md` with its output. A missing `gfortran` or `fpm` stops the gate.

## The Perl package (perl/)

`perl/` is the distribution `Math::RiceMath::Blackhole` (never published): FFI::Platypus over the C library, with the
same function names, settings and errors as `python/`, `r/` and `wasm/js/`. `tools/gen_perl.py` writes
`perl/lib/Math/RiceMath/Blackhole/Functions.pm` and the function list of `perl/README.md` from the C header; the gate
fails when they differ. The Perl code parses no settings text: the C library does. `tools/perl_test.sh` (the gate
runs it) runs perltidy and perlcritic with the files in `perl/`, builds with `Makefile.PL` and runs `prove`;
a missing tool or a missing FFI::Platypus is an error. `perl/t/05-coverage.t` reads the C header. `perl/README.md`
is the user page; `perl/t/06-readme.t` runs its example.

## The MATLAB package (matlab/)

`matlab/` is the package `ricemath.blackhole` for MATLAB and GNU Octave (never published). One MEX gateway
(`matlab/src/rmb_mex.c`) calls the C library; the parser of settings text is the one of the C library.
`tools/gen_matlab.py` writes `matlab/generated/table.c`, one `.m` file for each function and `_propagate` form in
`matlab/+ricemath/+blackhole/`, and `matlab/README.md`; the gate fails when a file differs. The gate runs
`tools/matlab_test.sh`: MEX build with `mkoctfile`, then the Octave tests of `matlab/tests/` (replay of
`tests/data/`, `spec/config_cases.tsv`, the coverage test of the C header, the example of the README).
A missing `octave` or `mkoctfile` is an error.

## The Excel add-in (excel-xll/)

`excel-xll/` is a native Excel add-in (`.xll`) over the static C library, with its own declarations of the Excel C API
(`excel-xll/src/xlcall_decl.h`). `excel-xll/src/udf_list.h` and `excel-xll/src/udf_u_list.h` are the lists of functions;
`tools/gen_excel_xll.py` writes them, `excel-xll/generated/` and the function section of `excel-xll/README.md` from
`capi/include/ricemath_blackhole.h`; the gate fails when a committed file differs. `core.c` and `xlconv.c` need no
Windows or Excel header, so `excel-xll/tests/host_test.c` runs the same code (reference files, `spec/config_cases.tsv`,
invalid inputs). `tools/excel_xll_test.sh` builds the `.xll` with `x86_64-w64-mingw32-gcc` and checks the exports
against the registration text. `tests/excel_xll_coverage.rs` reads the C header. A missing tool is an error.

## The Java package (java/)

`java/` is the package `com.ricemath.blackhole` (Java 22 or later, no dependency) over the C library with the Foreign
Function and Memory API. `tools/gen_java.py` writes `java/generated/` and the function list of `java/README.md` from
`capi/include/ricemath_blackhole.h`; the gate fails when they differ. `java/README.head.md` is the hand-written part of
the page. `tools/java_test.sh` builds with `-Xlint:all -Werror` and javadoc doclint and runs the test programs in
`java/test/` (replay, coverage of the header, errors, settings cases, threads, the page example).

## The Ada crate (ada/)

`ada/` is the Alire crate `ricemath_blackhole` (Ada 2022, written in Ada, not a binding). A call that can fail gives a
`Result` (status, argument, reason, line) and raises no exception for a bad input. Where the Rust function has more than
one number type, use a generic package over the real type; otherwise `Long_Float`. The machine epsilon is
`Real'Model_Epsilon`, never `Real'Epsilon`. `tools/gen_ada.py` writes `ada/src/ricemath_blackhole-settings_data.ads` from
`spec/`; the gate fails when it differs. `ada/gate.sh` builds with all warnings as errors and runs the AUnit tests in
`ada/tests/` (replay of `spec/config_cases.tsv`, coverage of `capi/include/ricemath_blackhole.h`); a missing tool is an
error. A header function without an Ada subprogram needs the line ``- `name`: reason`` in `ada/README.md`.

## Language folders

`kotlin/`, `php/`, `swift/` and `vb/` each have their package, tests, page and own `gate.sh`. A task of one language changes only its folder and its generator in tools/.

## One file for each writer

`tools/language_gaps/LANGUAGE.txt`: change only the file of your language, with
`python3 -I tools/check_language_functions.py --write`.
After a merge conflict in `tools/language_gaps.txt` or in this folder: take the version of the base
(when the base does not have the file, `git rm` it), then run the same command.
Never join both sides: this brings back lines of finished functions.
The command only takes lines away that the sources prove.

Many tasks run side by side, and two tasks never write the same file. The folder NAME.d/ makes the file NAME.EXT:
`python3 -I tools/parts.py --write` joins `_frame.EXT` and the parts. Run it before you read a joined file or run a tool alone.
Never commit a joined file and never change a `_frame` file: write your own part. WRITER is the name of your module or language;
a later task for the same module uses the last part of its own task name. A part that says the same key as the frame replaces it.

| For | Your file |
|---|---|
| a source that was read | `PROVENANCE.d/WRITER.KEY.md` (one table row) and `docs/bibliography/works.d/WRITER.KEY.toml` |
| a remark on the sources | `PROVENANCE.d/WRITER.md` |
| the change log | `CHANGELOG.d/WRITER.md` (lines that start with `- `) |
| the register of the functions | `docs/bibliography/functions.d/WRITER.toml` |
| a function with no source | `docs/missing-citations.d/WRITER.txt` (`name<TAB>reason`; `-name` removes a line of another file) |
| lint exceptions | `tools/lint/baseline.d/WRITER.txt` (`PATH COUNT`; `-PATH` removes a line) |
| a gate step | `tools/gate.d/NN-WRITER.sh` |
| the rules of a language folder | `AGENTS.md` in that folder |

A function cites only works of its own WRITER, of `seed` or of the frame. When another module has the source already, write your
own file with the same KEY; the join keeps one. src/lib.rs, Cargo.toml, Cargo.lock, README.md, the pages in docs/ and this file have no part: only a
task whose text names the file changes it, and two such tasks never run at the same time. A task for a new module needs a task
before it that adds the empty module to src/lib.rs.
After a merge of the base that stops in a joined file or in a `_frame` file: take the side of the base (a joined file is not in
git), and put the lines that your branch added into your own part. In src/MODULE.rs of your module take the side of your branch.
