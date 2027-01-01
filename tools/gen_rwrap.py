"""Writes the generated files of the R package r/ from the C header.

Usage: gen_rwrap.py          write the files
       gen_rwrap.py --check  fail when a committed file differs (the gate uses this)

Files: r/R/functions.R (one R function per C function), r/src/table.c (the table and the call switches),
r/NAMESPACE and r/man/functions.Rd. Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml.
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

BANNER = "Written by tools/gen_rwrap.py from capi/include/ricemath_blackhole.h. Do not edit."
SETTINGS_EXPORTS = ["describe_settings", "set_default_settings", "settings", "settings_from_env",
                    "settings_from_file", "settings_get", "settings_set", "settings_validate", "settings_yaml"]


def entries():
    """[(name, module, args, mode, plain_s, u_s)] in the order of the modules."""
    found = pw.parse_header()
    out = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            u_s = forms["u"][0].startswith("const rm_blackhole_settings*")
            out.append((f"{module}_{short}", args, mode, "with" in forms, u_s))
    return out


def kind(has_s, mode, n):
    return 100 * has_s + 10 * mode + n


def render_table(rows):
    c = ["/* " + BANNER + " */", '#include "rmb.h"', ""]
    c += ["", "const rmb_fn rmb_table[] = {"]
    plain_kinds, u_kinds = set(), set()
    for name, args, mode, with_, u_s in rows:
        pk, uk = kind(int(with_), int(mode), len(args)), kind(int(u_s), int(mode), len(args))
        plain_kinds.add(pk)
        u_kinds.add(uk)
        target = f"rm_blackhole_{name}_with" if with_ else f"rm_blackhole_{name}"
        c.append(f'    {{"{name}", {len(args)}, {int(mode)}, {pk}, {uk}, (rmb_any){target}, (rmb_any)rm_blackhole_{name}_u}},')
    c += ["};", f"const int rmb_table_len = {len(rows)};", ""]

    def switch(title, kinds, ptr, outtype, value):
        c.append(f"int {title}(const rmb_fn *f, const void *s, const uint8_t *m, size_t ml, {ptr} v, "
                 f"{outtype} *out, rm_blackhole_detail *d)")
        c.append("{")
        c.append("    (void)s; (void)m; (void)ml;")
        c.append("    switch (f->%s) {" % ("plain_kind" if title == "rmb_plain" else "u_kind"))
        for k in sorted(kinds):
            has_s, mode, n = k // 100, k // 10 % 10, k % 10
            types = (["const void *"] if has_s else []) + (["const uint8_t *", "size_t"] if mode else [])
            types += [value[0]] * n + [outtype + " *", "rm_blackhole_detail *"]
            call = (["s"] if has_s else []) + (["m", "ml"] if mode else []) + [value[1].format(i=i) for i in range(n)]
            c.append(f"    case {k}: return ((int32_t (*)({', '.join(types)}))f->{'plain' if title == 'rmb_plain' else 'u'})"
                     f"({', '.join(call + ['out', 'd'])});")
        c.extend(["    default: return RM_BLACKHOLE_INTERNAL;", "    }", "}", ""])

    switch("rmb_plain", plain_kinds, "const double *", "double", ("double", "v[{i}]"))
    switch("rmb_u", u_kinds, "const rm_blackhole_measured *", "rm_blackhole_uncertain",
           ("rm_blackhole_measured", "v[{i}]"))
    return "\n".join(c)


def render_r(rows):
    out = [f"# {BANNER}", ""]
    for name, args, mode, with_, u_s in rows:
        short = name.split("_", 1)[1]
        spec = pw.spec_of(short)
        sig = (["mode_key"] if mode else []) + args + ["std_dev = NULL", "settings = NULL"]
        out.append(f"#' {spec.get('formula', short)}")
        out.append(f"#' Units: {spec.get('units', 'SI')}.")
        out.append("#' @rdname functions")
        out.append("#' @export")
        out.append(f"{name} <- function({', '.join(sig)}) {{")
        lst = ", ".join(f"{a} = {a}" for a in args)
        out.append(f"  .rmb_call(\"{name}\", list({lst}), std_dev, settings{', mode_key' if mode else ''})")
        out.append("}")
        out.append("")
    return "\n".join(out)


def render_namespace(rows):
    names = sorted([r[0] for r in rows] + SETTINGS_EXPORTS)
    return ("# " + BANNER + "\nuseDynLib(ricemathblackhole, .registration = TRUE)\nS3method(print, ricemath_blackhole_settings)\n"
            + "".join(f"export({n})\n" for n in names))


def render_rd(rows):
    names = [r[0] for r in rows]
    usage = []
    for name, args, mode, _w, _u in rows:
        sig = (["mode_key"] if mode else []) + args + ["std_dev = NULL", "settings = NULL"]
        usage.append(f"{name}({', '.join(sig)})")
    return "\n".join(
        ["% " + BANNER, "\\name{functions}", "\\alias{functions}"] + [f"\\alias{{{n}}}" for n in names]
        + ["\\title{Black hole functions}",
           ("\\description{One function for each function of the Rust library. See docs/pages/functions.md for the "
            "formulas, units and ranges. Each argument is a numeric vector (recycled to one length).}"),
           "\\usage{", *usage, "}",
           "\\arguments{",
           ("\\item{std_dev}{NULL, or a named list with the standard deviation of each argument (a missing name is 0). "
            "A number is taken for a function with one argument. The result is then a data frame with the columns "
            "value, std_dev and warning.}"),
           ("\\item{settings}{NULL (the settings of the package), a settings object, or a named list of keys that "
            "replace values of a copy of the settings of the package.}"),
           "\\item{mode_key}{The key of a quasinormal mode set, for example berti06_l2_m2_n0.}",
           "}", ("\\value{A numeric vector, or a data frame when std_dev is given. An error is a condition of class "
                 "ricemath_blackhole_error.}")]
        + [""])


def main():
    rows = entries()
    files = {
        "r/src/table.c": render_table(rows) + "\n",
        "r/R/functions.R": render_r(rows),
        "r/NAMESPACE": render_namespace(rows),
        "r/man/functions.Rd": render_rd(rows),
    }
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
        sys.exit("gen_rwrap: differs from the generated text: " + ", ".join(bad))
    print(f"gen_rwrap: {len(rows)} functions")


main()
