"""Writes wasm/src/generated.rs from the exports of capi/ (plain and _with calls, the table of the
forms with uncertainty). With --check it only compares and exits 1 on a difference.

The names are the names of the C library with the prefix `rmw_` in place of `rm_blackhole_`.
The file also holds the tables `NATIVE_PLAIN` and `NATIVE_U`: the calls of the Rust functions, by the
name `<module>_<function>`, for the host tests and for tools/wasm_replay.mjs.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "wasm" / "src" / "generated.rs"


def wasm_name(c_name):
    assert c_name.startswith("rm_blackhole_"), c_name
    return "rmw_" + c_name[len("rm_blackhole_"):]


def build():
    lib = (ROOT / "capi/src/lib.rs").read_text()
    calls = re.findall(r"^(plain_fn|with_fn)!\(\s*(\w+),\s*([\w:]+),\s*\(([^)]*)\)\s*\);", lib, re.MULTILINE)
    if not calls:
        sys.exit("gen_wasm: no plain_fn!/with_fn! call found in capi/src/lib.rs")
    table = (ROOT / "capi/src/uncertain_table.rs").read_text()
    rows = re.findall(
        r"^\s*\((\w+), (\w+), (\w+), (\w+), (\w+), (\w+), (settings|nosettings), (\d+), \(([^)]*)\)\),$",
        table, re.MULTILINE)
    if not rows:
        sys.exit("gen_wasm: no row in capi/src/uncertain_table.rs")
    out = ["// Written by tools/gen_wasm.py from capi/src/lib.rs and capi/src/uncertain_table.rs. Do not edit.",
           "// Each row is one export; the tables at the end are the Rust calls for the host tests.",
           '#![cfg_attr(not(test), expect(clippy::wildcard_imports, reason = "the module is a part of the crate root"))]',
           '#![expect(clippy::indexing_slicing, reason = "the host tests index their own tables")]',
           "use super::*;", ""]
    plain = []
    for kind, name, path, args in calls:
        args = ", ".join(a.strip() for a in args.split(","))
        out.append(f"{kind}!({wasm_name(name)}, {path}, ({args}));")
        if kind == "plain_fn":
            mod = path.split("::")[-2]
            fn = path.split("::")[-1]
            idx = ", ".join(f"x[{i}]" for i in range(len(args.split(", "))))
            plain.append((f"{mod}_{fn}", len(args.split(", ")), f"|x| {path}({idx})"))
    out.append("")
    native_u = []
    for m, base, u, p, cu, cp, s, n, args in rows:
        args = ", ".join(a.strip() for a in args.split(","))
        out.append(f"u_fn!({s}, {n}, {m}, {u}, {wasm_name(cu)}, ({args}));")
        out.append(f"propagate_fn!({s}, {n}, {m}, {p}, {wasm_name(cp)});")
        meas = ", ".join(f"meas(x[{i}], sd[{i}])?" for i in range(int(n)))
        head = "&Settings::DEFAULT, " if s == "settings" else ""
        native_u.append((f"{m}_{base}", int(n),
                         f"|x, sd| ricemath_blackhole::{m}::{u}({head}{meas}).map(|r| (r.value, r.std_dev))"))
    out.append("")
    out.append("/// The Rust plain calls by `<module>_<function>`, with the default settings.")
    out.append("pub type PlainCall = fn(&[f64]) -> Result<f64, Error>;")
    out.append("/// The Rust `_u` calls by `<module>_<function>`: values and standard deviations in; value and sd out.")
    out.append("pub type UCall = fn(&[f64], &[f64]) -> Result<(f64, f64), UncertainError>;")
    out.append("/// The table of the plain calls.")
    out.append("pub static NATIVE_PLAIN: &[(&str, usize, PlainCall)] = &[")
    out += [f'    ("{n}", {a}, {c}),' for n, a, c in plain]
    out.append("];")
    out.append("/// The table of the `_u` calls.")
    out.append("pub static NATIVE_U: &[(&str, usize, UCall)] = &[")
    out += [f'    ("{n}", {a}, {c}),' for n, a, c in native_u]
    out.append("];")
    return "\n".join(out) + "\n"


def main():
    text = build()
    if "--check" in sys.argv:
        if not OUT.exists() or OUT.read_text() != text:
            sys.exit("gen_wasm: wasm/src/generated.rs differs; run tools/gen_wasm.py")
        print("gen_wasm: generated.rs is current")
        return
    OUT.write_text(text)


main()
