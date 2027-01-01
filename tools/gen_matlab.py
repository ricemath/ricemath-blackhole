"""Writes the generated files of the MATLAB package matlab/ from the C header.

Usage: gen_matlab.py          write the files
       gen_matlab.py --check  fail when a committed file differs (the gate uses this)

Files: matlab/generated/table.c (one C wrapper for each C function and the table), and in
matlab/+ricemath/+blackhole/ one .m file for each function (`<name>.m`) and for each `_propagate`
form (`<name>_propagate.m`). Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml.
The header is parsed by tools/gen_pywrap.py (the same parser as the other languages).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw  # its main() runs only as a script

BANNER = "Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit."
PKG = "matlab/+ricemath/+blackhole"


def entries():
    """[(name, args, mode, has_with, u_settings)] in the order of the modules; only functions with a _u form."""
    found = pw.parse_header()
    out = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            u_s = "u" in forms and forms["u"][0].startswith("const rm_blackhole_settings*")
            out.append((f"{module}_{short}", args, mode, "with" in forms, "u" in forms, "propagate" in forms, u_s))
    return out


def render_table(rows):
    c = ["/* " + BANNER + " */", '#include "rmb.h"', ""]
    table = []
    for name, args, mode, with_, has_u, has_p, u_s in rows:
        n = len(args)
        pre = (["s"] if with_ else []) + (["m", "ml"] if mode else [])
        call = ", ".join(pre + [f"v[{i}]" for i in range(n)] + ["out", "d"])
        target = f"rm_blackhole_{name}_with" if with_ else f"rm_blackhole_{name}"
        c.append(f"static int p_{name}(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, "
                 f"rm_blackhole_detail *d)\n{{\n    (void)s; (void)m; (void)ml;\n    return {target}({call});\n}}")
        upre = (["s"] if u_s else []) + (["m", "ml"] if mode else [])
        ucall = ", ".join(upre + [f"v[{i}]" for i in range(n)] + ["out", "d"])
        uname = f"rm_blackhole_{name}_u"
        if has_u:
            c.append(f"static int u_{name}(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, "
                     f"rm_blackhole_uncertain *out, rm_blackhole_detail *d)\n{{\n    (void)s; (void)m; (void)ml;\n"
                     f"    return {uname}({ucall});\n}}")
        if has_p:
            pcall = ", ".join(upre + ["v", "sd", "corr", "grad", "out", "d"])
            c.append(f"static int g_{name}(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, "
                     f"const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)\n{{\n"
                     f"    (void)s; (void)m; (void)ml;\n    return rm_blackhole_{name}_propagate({pcall});\n}}")
        table.append(f'    {{"{name}", {n}, {int(mode)}, p_{name}, {"u_" + name if has_u else "NULL"}, '
                     f'{"g_" + name if has_p else "NULL"}}},')
    c += ["const rmb_fn rmb_table[] = {", *table, "};", f"const int rmb_table_len = {len(rows)};", ""]
    return "\n".join(c)


def doc_lines(short):
    spec = pw.spec_of(short)
    return spec.get("formula", short), spec.get("units", "SI")


def render_plain(name, args, mode):
    short = name.split("_", 1)[1]
    formula, units = doc_lines(short)
    params = (["mode_key"] if mode else []) + args
    n = len(params)
    names = ", ".join(f"'{a}'" for a in args)
    lst = ", ".join(args)
    mode_arg = "mode_key" if mode else "''"
    return "\n".join([
        f"% {BANNER}",
        f"function [value, unc] = {name}({', '.join(params + ['opts'])})",
        f"% {formula}",
        f"% Units: {units}.",
        "% With two outputs the second is the uncertain part; opts.settings and opts.std_dev are optional.",
        f"  if nargin < {n}",
        f"    ricemath.blackhole.fail_('BadArgument', '{params[0] if n else 'argument'}', 'missing argument');",
        "  end",
        f"  if nargin < {n + 1}, opts = struct(); end",
        f"  [value, unc] = ricemath.blackhole.call_('{name}', {{{lst}}}, {{{names}}}, {mode_arg}, opts, nargout);",
        "end", ""])


def render_propagate(name, args, mode):
    params = (["mode_key"] if mode else []) + args
    n = len(params)
    names = ", ".join(f"'{a}'" for a in args)
    lst = ", ".join(args)
    mode_arg = "mode_key" if mode else "''"
    return "\n".join([
        f"% {BANNER}",
        f"function [value, unc] = {name}_propagate({', '.join(params + ['opts'])})",
        "% The uncertain result with a correlation matrix: opts.std_dev, opts.correlation, opts.settings.",
        "% unc has the fields std_dev, gradient and warning.",
        f"  if nargin < {n}",
        f"    ricemath.blackhole.fail_('BadArgument', '{params[0] if n else 'argument'}', 'missing argument');",
        "  end",
        f"  if nargin < {n + 1}, opts = struct(); end",
        f"  [value, unc] = ricemath.blackhole.propagate_('{name}', {{{lst}}}, {{{names}}}, {mode_arg}, opts);",
        "end", ""])


README_HEAD = """<!-- user-page -->
# ricemath.blackhole for MATLAB and GNU Octave

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

This package gives the functions of the ricemath-blackhole library to MATLAB and GNU Octave: Kerr orbits,
accretion, winds, sub-grid models, tidal disruption, binaries, gravitational waves, remnants and orbits. The
functions call the C library of ricemath-blackhole, so a result has the same bits as the result of the Rust
library. Each function works on arrays, element by element, and can give an uncertain result.

## Install

Build the C library, then build the gateway with `matlab/build.sh`. The script uses `mkoctfile` of GNU Octave and
prints the folder where it wrote `rmb_mex`. Then put two folders on the path: the folder `matlab/` of the
source and the folder that the script printed.

```sh
cargo build --release -p ricemath-blackhole-capi
RMB_CAPI_LIB=target/release/libricemath_blackhole_capi.a sh matlab/build.sh /tmp/rmb
```

```matlab
addpath('matlab'); addpath('/tmp/rmb');
```

## Example

```matlab
v = ricemath.blackhole.kerr_isco_radius_rg([0 0.5 1]);
fprintf('%.4f %.4f %.4f\\n', v);
[v, u] = ricemath.blackhole.kerr_isco_radius_rg(0.5, struct('std_dev', 0.01));
fprintf('%.4f +- %.4f\\n', v, u.std_dev);
try
  ricemath.blackhole.kerr_isco_radius_rg(2);
catch err
  disp(err.identifier);
  disp(err.message);
end
```

```text
6.0000 4.2330 1.0000
4.2330 +- 0.0391
ricemath:blackhole:OutOfRange
OutOfRange: the argument is outside its range (spin) (element 1)
```

## How to read an error

An error has the identifier `ricemath:blackhole:<kind>`. The message gives the kind, the reason, the name of the
argument in brackets and, for an array, the number of the element that failed. The kinds are `BadArgument`,
`OutOfRange`, `NotFinite`, `BadStdDev`, `BadCorrelation`, `Unavailable`, `UnknownKey`, `UnknownSet`, `BadNumber`,
`NegativeStdDev`, `BadSyntax`, `TooDeep`, `DuplicateKey`, `DuplicateSection`, `NotSupported` and `Io`. An error
does not stop MATLAB or Octave: use `try` and `catch`.

## How to give an uncertainty

The last argument of each function is an optional struct `opts`. With the second output, the function gives the
uncertain result. `opts.std_dev` is a struct with the name of an argument and its standard deviation (a missing
name is 0). A function with one argument also takes a number. The second output has the fields `std_dev` and
`warning` (an empty text, or `NEAR_LIMIT` or `OUTSIDE_CALIBRATION` with the name of the input).

```matlab
[v, u] = ricemath.blackhole.tde_tidal_radius(1e6, 1, 1, struct('std_dev', struct('mass_msun', 1e4)));
```

The function with the ending `_propagate` takes numbers (not arrays) and `opts.correlation`, a square matrix with
one row for each argument. Its second output has the fields `std_dev`, `gradient` and `warning`.

## Settings

A function that uses a constant of a paper reads it from the settings. Give other settings with `opts.settings`:
a settings object, or a cell array of key and value pairs.

| Function | Use |
|---|---|
| `ricemath.blackhole.settings(key, value, ...)` | a copy of the default settings with keys replaced |
| `ricemath.blackhole.settings_from_file(path)` | the defaults with a YAML file applied |
| `ricemath.blackhole.settings_from_env()` | the defaults with the variables `RICEMATH_BLACKHOLE_*` applied |
| `ricemath.blackhole.set_default_settings(s)` | the settings that all calls use from now on |
| `ricemath.blackhole.settings_set(s, key, value)` | a number, `[value std_dev]`, or the name of a set |
| `ricemath.blackhole.settings_get(s, key)` | `[value std_dev]` |
| `ricemath.blackhole.settings_validate(s)` | validate settings; raise an error for invalid settings |
| `ricemath.blackhole.settings_yaml(s)` | the settings as YAML text |
| `ricemath.blackhole.describe_settings(s)` | the key, value, unit, citation and meaning of each setting |

At load time the default settings are the defaults of the library, then the file that the variable
`RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`.

## Batch calls

The array forms below provide the batch operations. They preserve the input shape and accept scalar
broadcasting. The `_with` settings are given as `opts.settings`. A bad element raises an error naming its
index; these calls return an array on success rather than the C batch status and partially filled output.

| C header function | MATLAB array function |
|---|---|
| `batch_gw_frequency_hz_with` | `ricemath.blackhole.gw_gw_frequency_hz` |
| `batch_horizon_radius_rg` | `ricemath.blackhole.kerr_horizon_radius_rg` |
| `batch_isco_efficiency` | `ricemath.blackhole.kerr_isco_efficiency` |
| `batch_isco_radius_rg` | `ricemath.blackhole.kerr_isco_radius_rg` |
| `batch_orbital_frequency_hz_with` | `ricemath.blackhole.kerr_orbital_frequency_hz` |
| `batch_photon_orbit_radius_rg` | `ricemath.blackhole.kerr_photon_orbit_radius_rg` |
| `batch_strain_amplitude_face_on_with` | `ricemath.blackhole.gw_strain_amplitude_face_on` |

## Functions

The name of a function is the module and the function, for example `ricemath.blackhole.kerr_isco_radius_rg`.
The inputs have the units in their names; a name with no unit is in SI or has no dimension. A function that
has a `_propagate` form has the file with this ending.

"""

README_TAIL = """
## Release notes

Version 0.1.0: the first release. All functions of the C library, the uncertain results, the `_propagate`
forms and the settings.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
"""


def result_rows():
    """{short name: (result, range)} from the tables of docs/pages/functions.md."""
    rows = {}
    for line in (ROOT / "docs/pages/functions.md").read_text().splitlines():
        if not line.startswith("|"):
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        m = re.match(r"`(?:\w+::)?(\w+)", cells[0])
        if m and len(cells) >= 3:
            rows.setdefault(m.group(1), (cells[1], cells[2]))
    return rows


def render_readme(rows):
    table = result_rows()
    out = [README_HEAD.rstrip("\n"), "", "| Function | Inputs | Units | Result | Range |", "|---|---|---|---|---|"]
    for name, args, mode, _w, _u, has_p, _us in rows:
        short = name.split("_", 1)[1]
        spec = pw.spec_of(short)
        res, rng = table.get(short, (spec.get("formula", ""), spec.get("range", "")))
        inputs = ", ".join((["mode_key"] if mode else []) + args)
        out.append(f"| `{name}`{' (and `_propagate`)' if has_p else ''} | {inputs} | "
                   f"{spec.get('units', 'SI').replace('|', '/')} | {res.replace('|', '/')} | {rng.replace('|', '/')} |")
    return "\n".join(out) + "\n" + README_TAIL + pw.number_exclusions("- `")


def render_validate():
    """Render the settings validator with the shared settings failure conversion."""
    return "\n".join([
        f"% {BANNER}",
        "function settings_validate(s)",
        "% Validate a settings object; raise a ricemath:blackhole error on failure.",
        "  if ~isstruct(s) || ~isscalar(s) || ~isfield(s, 'block')",
        "    ricemath.blackhole.fail_('BadArgument', 'settings', 'must be a settings object');",
        "  end",
        "  ricemath.blackhole.check_(rmb_mex('validate', s.block));",
        "end", ""])


def main():
    rows = entries()
    files = {"matlab/generated/table.c": render_table(rows), "matlab/README.md": render_readme(rows)}
    for name, args, mode, _w, _u, has_p, _us in rows:
        files[f"{PKG}/{name}.m"] = render_plain(name, args, mode)
        if has_p:
            files[f"{PKG}/{name}_propagate.m"] = render_propagate(name, args, mode)
    files[f"{PKG}/settings_validate.m"] = render_validate()
    bad = []
    for rel, text in files.items():
        path = ROOT / rel
        if "--check" in sys.argv:
            if not path.is_file() or path.read_text() != text:
                bad.append(rel)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
    if "--check" in sys.argv:
        stale = [p.name for p in (ROOT / PKG).glob("*.m")
                 if p.read_text().startswith(f"% {BANNER}") and f"{PKG}/{p.name}" not in files]
        bad += stale
    if bad:
        sys.exit("gen_matlab: differs from the generated text: " + ", ".join(bad[:10]))
    print(f"gen_matlab: {len(rows)} functions, {len(files)} files")


if __name__ == "__main__":
    main()
