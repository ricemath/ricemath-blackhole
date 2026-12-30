"""Lists the public `_u` and `_propagate` forms of the crate (from src/*.rs), one row per function.

Each row: module, base name, settings (yes/no), number of inputs, input names, extra arguments.
The row `extra` is not empty when a form has an argument that is not a `Measured` (for example a mode).
Usage: list_uncertain_forms.py
"""
import re
import sys
from pathlib import Path

SRC = Path(__file__).resolve().parent.parent / "src"
MODULES = ["kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit"]


def split_params(text):
    out, depth, cur = [], 0, ""
    for ch in text:
        if ch in "<([":
            depth += 1
        elif ch in ">)]":
            depth -= 1
        if ch == "," and depth == 0:
            out.append(cur.strip())
            cur = ""
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return out


def need(pattern, body, mod):
    """Returns the match of the pattern in the body, or stops with a clear message."""
    found = re.search(pattern, body)
    if found is None:
        sys.exit(f"list_uncertain_forms: no match for {pattern!r} in a forms block of {mod}.rs")
    return found


def rows():
    found = {}
    for mod in MODULES:
        text = (SRC / f"{mod}.rs").read_text()
        for m in re.finditer(r"forms(_plain)?!\s*\{(.*?)\n\s*\}", text, re.DOTALL):
            body = m.group(2)
            u = need(r"\bu (\w+)_u\b", body, mod).group(1)
            n = int(need(r"\bn (\d+)", body, mod).group(1))
            args = [a.strip() for a in need(r"args \(([^)]*)\)", body, mod).group(1).split(",")]
            found[(mod, u)] = (mod, u, "no" if m.group(1) else "yes", n, args, [])
        for m in re.finditer(r"pub fn (\w+)_u\(([^{]*?)\)\s*->", text, re.DOTALL):
            params = split_params(m.group(2))
            settings = bool(params) and params[0].startswith("settings: &Settings")
            if settings:
                params = params[1:]
            args = [p.split(":")[0].strip() for p in params if "Measured<f64>" in p]
            extra = [p for p in params if "Measured<f64>" not in p]
            found[(mod, m.group(1))] = (mod, m.group(1), "yes" if settings else "no", len(args), args, extra)
    return sorted(found.values())


TABLE = Path(__file__).resolve().parent.parent / "capi" / "src" / "uncertain_table.rs"


def table_text():
    """The text of capi/src/uncertain_table.rs: one row for each form without an extra argument.
    The forms with an extra argument (the calibration set of a mode) are written by hand in capi."""
    out = ["// Written by tools/list_uncertain_forms.py --write from the public forms of src/. Do not edit.",
           "// Row: (module, plain call, u form, propagate form, C name of u, C name of propagate, settings, inputs, (names)).",
           "",
           "/// Calls the macro `$cb` with the rows of the table of the forms with uncertainty.",
           "#[macro_export]",
           "macro_rules! uncertain_forms {",
           "    ($cb:ident) => {",
           "        $cb! {"]
    for mod, name, settings, n, args, extra in rows():
        if extra:
            continue
        c = f"rm_blackhole_{mod}_{name}"
        out.append(f"            ({mod}, {name}, {name}_u, {name}_propagate, {c}_u, {c}_propagate, "
                   f"{'settings' if settings == 'yes' else 'nosettings'}, {n}, ({', '.join(args)})),")
    return "\n".join(out + ["        }", "    };", "}", ""])


if __name__ == "__main__":
    if "--write" in sys.argv:
        TABLE.write_text(table_text())
        sys.exit(0)
    if "--check" in sys.argv:
        if not TABLE.exists() or TABLE.read_text() != table_text():
            sys.exit("list_uncertain_forms: capi/src/uncertain_table.rs differs; run --write")
        print("list_uncertain_forms: table is current")
        sys.exit(0)
    for mod, name, settings, n, args, extra in rows():
        print(mod, name, settings, n, ",".join(args), "|", "; ".join(extra))
    print(len(rows()), "functions", file=sys.stderr)
