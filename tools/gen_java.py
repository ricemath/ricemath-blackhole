"""Writes the generated files of the Java package java/ from the C header.

Usage: gen_java.py          write the files
       gen_java.py --check  fail when a committed file differs (the gate uses this)

Files: java/generated/com/ricemath/blackhole/Blackhole.java (one static method for each C function and form)
and java/generated/com/ricemath/blackhole/Kinds.java (the names of the status codes).
Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml (formula and units for the doc comment).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

FOOTER = """---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
"""
BANNER = "Written by tools/gen_java.py from capi/include/ricemath_blackhole.h. Do not edit."
OUT = "java/generated/com/ricemath/blackhole/"


def esc(text):
    """Text for a doc comment."""
    for old, new in (("&", "&amp;"), ("<", "&lt;"), (">", "&gt;"), ("@", "&#64;"), ("{", "&#123;"), ("}", "&#125;"), ("*/", "* /")):
        text = text.replace(old, new)
    return text


def entries():
    """[(module, short, args, mode, plain_s, u_s, p_s, has_u)] in the order of the modules."""
    found = pw.parse_header()
    out = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            f = found[module][short]
            args, mode = pw.python_args(f["plain"])
            u_s = "u" in f and f["u"][0].startswith("const rm_blackhole_settings*")
            p_s = "propagate" in f and f["propagate"][0].startswith("const rm_blackhole_settings*")
            out.append((module, short, args, mode, "with" in f, u_s, p_s, "u" in f, "propagate" in f))
    return out


def kinds():
    """[(status, Name)] from the #define lines of the header (statuses other than 0 and the warnings)."""
    out = []
    for name, value in re.findall(r"^#define RM_BLACKHOLE_(\w+) (\d+)$", pw.HEADER.read_text(), re.MULTILINE):
        if name.startswith("WARNING_") or name == "OK":
            continue
        words = [w for w in name.split("_") if w not in ("ERROR", "UNCERTAIN", "CONFIG")]
        out.append((int(value), "".join(w.capitalize() for w in words)))
    return out


def render_kinds():
    rows = "\n".join(f'            case {v} -> "{n}";' for v, n in kinds())
    return f"""package com.ricemath.blackhole;

/** The names of the status codes of the C library. {BANNER} */
final class Kinds {{
    private Kinds() {{
    }}

    /**
     * The name of a status code.
     *
     * @param status the status that a C call returned
     * @return the kind name, or Status plus the number for an unknown code
     */
    static String name(int status) {{
        return switch (status) {{
{rows}
            default -> "Status" + status;
        }};
    }}
}}
"""


def emit(out, doc, rtype, rdoc, name, params, call):
    """Append one documented static method; params: [(java type, name, doc)]."""
    out += ["    /**", f"     * {esc(doc)}", "     *"]
    out += [f"     * @param {p} {d}" for _t, p, d in params]
    out += [f"     * @return {rdoc}", "     * @throws BlackholeException when the library rejects an input", "     */"]
    sig = ", ".join(f"{t} {p}" for t, p, _d in params)
    out += [f"    public static {rtype} {name}({sig}) {{", f"        return {call};", "    }", ""]


def settings_variants(flag):
    """[False, True] when the function takes settings, else [False]."""
    return [False, True] if flag else [False]


def emit_row(out, row):
    """Append every Java form of one header function."""
    module, short, args, mode, with_, u_s, p_s, has_u, has_p = row
    full = f"{module}_{short}"
    spec = pw.spec_of(short)
    doc = f"{spec.get('formula', short)}. Units: {spec.get('units', 'SI')}."
    sett = ("Settings", "settings", "the settings, or null for the default settings")
    modes = [("String", "modeKey", "the key of a quasinormal mode set")] if mode else []
    mnull = "modeKey" if mode else "null"
    names = ", ".join(args)

    def call(kind, flag, with_s, tail):
        return f'Native.{kind}("{full}", {str(flag).lower()}, {"settings" if with_s else "null"}, {mnull}, {tail})'

    dbl = [("double", a, "the input " + a) for a in args]
    meas = [("Measured", a, "the input " + a + " with its standard deviation") for a in args]
    vec = [("double[]", "values", "the values of the inputs"), ("double[]", "stdDevs", "their standard deviations"),
           ("double[][]", "correlation", "the correlation matrix, or null for no correlation")]
    for with_s in settings_variants(with_):
        emit(out, doc, "double", "the value", full, ([sett] if with_s else []) + modes + dbl,
             call("plain", with_, with_s, f"new double[] {{{names}}}"))
    for with_s in settings_variants(u_s) if has_u else []:
        emit(out, doc + " With standard deviations.", "Uncertain", "the value, its standard deviation and a warning",
             full + "_u", ([sett] if with_s else []) + modes + meas,
             call("uncertain", u_s, with_s, f"new Measured[] {{{names}}}"))
    for with_s in settings_variants(p_s) if has_p else []:
        emit(out, doc + " With a correlation matrix.", "Uncertain", "the result with its gradient",
             full + "_propagate", ([sett] if with_s else []) + modes + vec,
             call("propagate", p_s, with_s, "values, stdDevs, correlation"))


def render_blackhole(rows):
    out = ["package com.ricemath.blackhole;", "",
           f"/** One static method for each function of the C library. {BANNER} */",
           "public final class Blackhole {", "    private Blackhole() {", "    }", ""]
    for row in rows:
        emit_row(out, row)
    out.append("}")
    return "\n".join(out) + "\n"


def render_readme(rows):
    head = (ROOT / "java" / "README.head.md").read_text()
    out = [head.rstrip("\n"), ""]
    for module in pw.MODULES:
        out += [f"### Module `{module}`", ""]
        for m, short, args, mode, with_, u_s, p_s, has_u, has_p in rows:
            if m != module:
                continue
            spec = pw.spec_of(short)
            sig = ", ".join((["String modeKey"] if mode else []) + [f"double {a}" for a in args])
            forms = ["plain"] + (["settings"] if with_ else []) + (["_u"] if has_u else []) + (["_propagate"] if has_p else [])
            out.append(f"- `{module}_{short}({sig})` ({', '.join(forms)}): {spec.get('formula', short)}. "
                       f"Units: {spec.get('units', 'SI')}. Result: `double`.")
        out.append("")
    return "\n".join(out).rstrip("\n") + "\n\n" + FOOTER + pw.number_exclusions("Not provided: `")


def main():
    rows = entries()
    files = {"java/README.md": render_readme(rows), OUT + "Blackhole.java": render_blackhole(rows), OUT + "Kinds.java": render_kinds()}
    bad = []
    for rel, text in files.items():
        path = ROOT / rel
        if "--check" in sys.argv:
            if not path.is_file() or path.read_text() != text:
                bad.append(rel)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
    if bad:
        sys.exit("gen_java: differs from the generated text: " + ", ".join(bad))
    print(f"gen_java: {len(rows)} functions")


main()
