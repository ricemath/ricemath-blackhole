# The Python package

`python/` holds the package `pyrmathblackhole` (Python 3.10 or later, no dependency). It calls the C library
(see `docs/c-api.md`) with `ctypes`. Python opens files and reads the environment; the text goes to the parser
of the C library, so all languages accept the same text (`spec/settings.md`).

## The library file

The loader looks first in `python/pyrmathblackhole/_lib/`, then in the file named by `PYRMATHBLACKHOLE_LIB`,
then in `target/release/` and `target/debug/` of the repository. No built library is a tracked file.

```sh
cargo build --release -p ricemath-blackhole-capi
PYTHONPATH=python python3 -c "import pyrmathblackhole as rb; print(rb.settings.radiative_efficiency)"
```

## Settings

```python
import pyrmathblackhole as rb
from fractions import Fraction

s = rb.Settings()                      # the defaults
s = rb.Settings.from_file("ricemath.yml")
s = rb.Settings.from_env()             # RICEMATH_BLACKHOLE_*
s = rb.load_env_file(".env")           # does not change os.environ
s.radiative_efficiency = Fraction(1, 3)   # exact
s.radiative_efficiency = (0.1, 0.02)      # value and standard deviation
s.constants.speed_of_light                # a Measured: a float with .std_dev
s.constants = "codata2022_iau2015"        # select a named set
s.yaml(); s.fingerprint(); s.copy()
```

## Order of the sources

At import the module object `rb.settings` is built from: the defaults, the file that `RICEMATH_CONFIG` names,
the variables `RICEMATH_BLACKHOLE_*`. The package never searches a folder for a file. After that come the values
that the program sets on `rb.settings`, and last the argument `settings=` of one call (a `Settings`, or a dict of
keys that replace values of a copy of `rb.settings`).

```python
from pyrmathblackhole import kerr
kerr.gravitational_radius(1e6, settings={"constants.speed_of_light": 1e8})
```

## Errors

`ConfigError` (config text), `SettingError` and `LibraryError` are also a `ValueError`. Fields: `kind`, `line`,
`key`, `reason`, and `file` when a file is the source. A wrong file at import gives an error that names the
file and the line. An unknown attribute raises `AttributeError`.

## Functions

Each module (`kerr`, `accretion`, `winds`, `subgrid`, `tde`, `binary`, `gw`, `remnant`, `orbit`) has every public
function of the Rust module, with the Rust name and keyword names equal to the Rust arguments. The files are
written by `tools/gen_pywrap.py` from `capi/include/ricemath_blackhole.h` and committed; the gate fails when they
differ (`python3 -I tools/gen_pywrap.py` writes them).

```python
from pyrmathblackhole import Measured, kerr, remnant, QnmMode, calibrations
kerr.isco_radius_rg(0.5)                       # a float
r = kerr.isco_radius_rg(Measured(0.5, 0.01))   # Uncertain: value, std_dev, warning
kerr.orbital_frequency_hz(Measured(1e6, 1e5), 0.5, 6.0,
                          correlation=[[1, 0, 0], [0, 1, 0], [0, 0, 1]]).gradient
remnant.qnm_frequency_hz(QnmMode.BERTI06_L2_M2_N0, 1e6, 0.5)   # a calibration set by key
calibrations()                                 # {key: citation}
```

Without `settings=` a call uses the module object `rb.settings`. A plain number gives a `float`. When an
argument is a `Measured` (or an `Uncertain`) the same name gives an `Uncertain` (a `Measured` with `warning`);
`correlation=` takes the matrix of the inputs and also sets `gradient`. Invalid input raises `SettingError`
(a `ValueError`).

## Open

The `budget=True` form (three parts and the total) is not wrapped: the C library has no call for it.

## Tests

`python3 -I -m unittest discover -s python/tests` (the gate runs it). It covers each case of
`spec/config_cases.tsv`, the order of the sources, a wrong key, `RICEMATH_CONFIG` in a new process, and four threads.

## Describe, arrays, wheel and user page

- `Settings.describe(as_dict=False)` lists each key with value, standard deviation, unit, citation and source (`default`, `file` with line, `environment` variable, `program`). The sources are noted in Python; the units and citations come from `rm_blackhole_settings_info`.
- `kerr.isco_radius_rg_batch(...)` and the six other `_batch` functions (`pyrmathblackhole/_batch.py`) take a list, an `array.array` or a buffer and give `array.array('d')`.
- `python/tests/test_wheel_contract.py` builds a wheel from a temporary copy of `python/` without network and checks it. `python/README.md` is the user page; `python/tests/test_user_page.py` runs its examples.

The same functions are in the Excel (Office.js) package `excel/`, with the same settings and errors (`excel/README.md`).

The C# assembly `Ricemath.Blackhole` in `csharp/` has the same functions: see `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## COBOL

The COBOL package in `cobol/` uses the same function names, settings and errors as this package. See `cobol/README.md` and `docs/cobol.md`.

## Perl

The Perl package has the same function names, settings and errors as this package. See `docs/perl.md`.

## MATLAB and GNU Octave

The MATLAB and GNU Octave package `ricemath.blackhole` in `matlab/` has the same function names, settings and errors (see `matlab/README.md`).

The Excel add-in `excel-xll/` has the same functions, settings and errors as worksheet functions; see `excel-xll/README.md`.

See also `docs/java.md` for the Java package with the same function names, settings and errors.

## Ada

The Ada library `ricemath_blackhole` in `ada/` has the same function names, settings and errors, without the forms with an uncertainty. See `ada/README.md`.

## Go

The Go package in `go/` (module `github.com/ricemath/ricemath-blackhole/go`) has the same function names (in PascalCase), settings and errors. See `go/README.md`.
