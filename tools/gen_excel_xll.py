"""Writes the generated files of the Excel add-in excel-xll/ from the C header.

Usage: gen_excel_xll.py          write the files
       gen_excel_xll.py --check  fail when a committed file differs (the gate uses this)

Files: excel-xll/src/udf_list.h and excel-xll/src/udf_u_list.h (the lists of functions), excel-xll/generated/dispatch.c
(the call switches), excel-xll/generated/udf_wrappers.c (the exported functions) and the function section of
excel-xll/README.md (between the marks `functions:start` and `functions:end`).
Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

BANNER = "Written by tools/gen_excel_xll.py from capi/include/ricemath_blackhole.h. Do not edit."
START, END = "<!-- functions:start -->", "<!-- functions:end -->"


def entries():
    """[dict] in the order of the modules: name, args, mode, with (plain has _with), u_s, p_s."""
    found = pw.parse_header()
    out = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            out.append({
                "name": f"{module}_{short}", "short": short, "args": args, "mode": mode, "with": "with" in forms,
                "u_s": forms["u"][0].startswith("const rm_blackhole_settings*"),
                "p_s": forms["propagate"][0].startswith("const rm_blackhole_settings*"),
            })
    return out


def batch_entries(rows):
    """Derive worksheet batch names and scalar signatures from the C header."""
    out = []
    for name in re.findall(r"^int32_t rm_blackhole_(batch_\w+)\(", pw.HEADER.read_text(), re.MULTILINE):
        short = name.removeprefix("batch_").removesuffix("_with")
        scalar = next(e for e in rows if e["short"] == short)
        out.append({**scalar, "name": name, "scalar": scalar["name"]})
    return out


def render_batch_wrappers(rows):
    """Expose ranges through the same scalar dispatch and settings as individual cells."""
    out = []
    for e in batch_entries(rows):
        names = e["args"] + (["settings"] if e["with"] else [])
        out += [f"RMX_EXPORT LPXLOPER12 RMX_CALL rmx_{e['name']}({', '.join('LPXLOPER12 ' + n for n in names)})",
                "{", f"    LPXLOPER12 a[] = {{{', '.join(e['args'])}}};",
                f"    return rmx_xl_batch(RMX_IDX_{e['scalar']}, a, {'settings' if e['with'] else 'NULL'});", "}", ""]
    return "\n".join(out)


def render_batch_registration(rows):
    """Rows included by the registration table, generated with the wrappers."""
    out = [f"/* {BANNER} */"]
    for e in batch_entries(rows):
        args = e["args"] + (["settings"] if e["with"] else [])
        out.append(f'{{"rmx_{e["name"]}", "BLACKHOLE_{e["name"].upper()}", "{",".join(args)}"}},')
    return "\n".join(out) + "\n"


def xl_args(e, form):
    lead = ["mode_key"] if e["mode"] else []
    if form == "plain":
        return lead + e["args"] + (["settings"] if e["with"] else [])
    if form == "u":
        return lead + e["args"] + ["std_dev_" + a for a in e["args"]] + (["settings"] if e["u_s"] else [])
    return lead + ["values", "std_devs", "correlation"] + (["settings"] if e["p_s"] else [])


def render_list(rows):
    out = [f"/* {BANNER} */"]
    for e in rows:
        out.append(f'RMX_UDF({e["name"]}, {len(e["args"])}, {int(e["mode"])}, {int(e["with"])}, '
                   f'"{",".join(xl_args(e, "plain"))}")')
    return "\n".join(out) + "\n"


def render_u_list(rows):
    out = [f"/* {BANNER} */"]
    for e in rows:
        out.append(f'RMX_UDF_U({e["name"]}, {len(e["args"])}, {int(e["mode"])}, {int(e["u_s"])}, {int(e["p_s"])}, '
                   f'"{",".join(xl_args(e, "u"))}", "{",".join(xl_args(e, "propagate"))}")')
    return "\n".join(out) + "\n"


def render_dispatch(rows):
    c = ["/* " + BANNER + " */", '#include "rmx.h"', ""]

    def switch(title, ptr, outtype, kinds, form):
        c.append(f"int {title}(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, {ptr} v, "
                 f"const double *sd, const double *corr, {outtype} *out, double *grad, rm_blackhole_detail *d)")
        c.append("{")
        c.append("    (void)s; (void)m; (void)ml; (void)sd; (void)corr; (void)grad;")
        c.append(f"    switch (f->{'prop' if form == 'p' else form}_kind) " + "{")
        for k in sorted(kinds):
            if form == "p":
                has_s, mode, n = k // 10, k % 10, 0
                types = (["const void *"] if has_s else []) + (["const uint8_t *", "size_t"] if mode else [])
                types += ["const double *"] * 3 + ["double *", outtype + " *", "rm_blackhole_detail *"]
                call = (["s"] if has_s else []) + (["m", "ml"] if mode else []) + ["v", "sd", "corr", "grad"]
            else:
                has_s, mode, n = k // 100, k // 10 % 10, k % 10
                types = (["const void *"] if has_s else []) + (["const uint8_t *", "size_t"] if mode else [])
                types += [("double" if form == "plain" else "rm_blackhole_measured")] * n
                types += [outtype + " *", "rm_blackhole_detail *"]
                call = (["s"] if has_s else []) + (["m", "ml"] if mode else [])
                call += [f"v[{i}]" if form == "plain" else f"mv[{i}]" for i in range(n)]
            fn = {"plain": "plain", "u": "u", "p": "prop"}[form]
            pre = ""
            if form == "u":
                pre = (f"{{ rm_blackhole_measured mv[8]; for (int i = 0; i < {n}; i++) {{ mv[i].value = v[i]; "
                       "mv[i].std_dev = sd[i]; } ")
            body = (f"return ((int32_t (*)({', '.join(types)}))f->{fn})({', '.join(call + ['out', 'd'])});")
            c.append(f"    case {k}: {pre}{body}{' }' if pre else ''}")
        c.extend(["    default: return RM_BLACKHOLE_INTERNAL;", "    }", "}", ""])

    pk = {100 * int(e["with"]) + 10 * int(e["mode"]) + len(e["args"]) for e in rows}
    uk = {100 * int(e["u_s"]) + 10 * int(e["mode"]) + len(e["args"]) for e in rows}
    ppk = {10 * int(e["p_s"]) + int(e["mode"]) for e in rows}
    switch("rmx_plain", "const double *", "double", pk, "plain")
    switch("rmx_u", "const double *", "rm_blackhole_uncertain", uk, "u")
    switch("rmx_prop", "const double *", "rm_blackhole_uncertain", ppk, "p")
    return "\n".join(c)


def render_wrappers(rows):
    c = ["/* " + BANNER + " */", '#include "rmx.h"', ""]

    def one(e, suffix, form, call):
        names = xl_args(e, form)
        params = ", ".join(f"LPXLOPER12 {n}" for n in names)
        c.append(f"RMX_EXPORT LPXLOPER12 RMX_CALL rmx_{e['name']}{suffix}({params})")
        c.append("{")
        c.extend(call(e, names))
        c.append("}")
        c.append("")

    def plain(e, names):
        k = len(e["args"]) + int(e["mode"])
        return [f"    LPXLOPER12 a[] = {{{', '.join(names[:k]) or 'NULL'}}};",
                f"    return rmx_xl_plain(RMX_IDX_{e['name']}, a, {'settings' if e['with'] else 'NULL'});"]

    def uform(e, names):
        k = len(e["args"]) + int(e["mode"])
        n = len(e["args"])
        return [f"    LPXLOPER12 a[] = {{{', '.join(names[:k])}}};",
                f"    LPXLOPER12 s[] = {{{', '.join(names[k:k + n]) or 'NULL'}}};",
                f"    return rmx_xl_u(RMX_IDX_{e['name']}, a, s, {'settings' if e['u_s'] else 'NULL'});"]

    def prop(e, names):
        lead = "mode_key" if e["mode"] else "NULL"
        tail = "settings" if e["p_s"] else "NULL"
        return [(f"    return rmx_xl_propagate(RMX_IDX_{e['name']}, {lead}, values, std_devs, correlation, "
                 + f"{tail});")]

    for e in rows:
        one(e, "", "plain", plain)
    for e in rows:
        one(e, "_u", "u", uform)
    for e in rows:
        one(e, "_p", "propagate", prop)
    return "\n".join(c) + "\n" + render_batch_wrappers(rows)


def render_readme_functions(rows):
    out = [START, ""]
    module = None
    for e in rows:
        mod = e["name"].split("_", 1)[0]
        if mod != module:
            module = mod
            out += [f"### Module {mod}", ""]
        spec = pw.spec_of(e["short"])
        up = e["name"].upper()
        out.append(f"#### BLACKHOLE_{up}")
        out.append("")
        out.append(f"- Call: `=BLACKHOLE_{up}({', '.join(xl_args(e, 'plain'))})`")
        out.append(f"- Inputs: {', '.join('`' + a + '`' for a in xl_args(e, 'plain'))}.")
        out.append(f"- Formula: {spec.get('formula', e['short'])}")
        out.append(f"- Units: {spec.get('units', 'SI')}.")
        out.append("- Result: one number. Forms with uncertainty: "
                   f"`BLACKHOLE_{up}_U` and `BLACKHOLE_{up}_PROPAGATE`.")
        out.append("")
    out += ["### Batch calls", "", "Inputs are equal-shaped numeric ranges or single cells. The result has the same shape.",
            "Each element uses the corresponding scalar function; a bad element gives one error for the whole call.", ""]
    for e in batch_entries(rows):
        args = e["args"] + (["settings"] if e["with"] else [])
        out += [f"- `=BLACKHOLE_{e['name'].upper()}({', '.join(args)})`", ""]
    out.append(END)
    return "\n".join(out)


def readme_text(rows):
    path = ROOT / "excel-xll" / "README.md"
    text = path.read_text() if path.is_file() else f"{START}\n{END}\n"
    a, b = text.index(START), text.index(END) + len(END)
    return text[:a] + render_readme_functions(rows) + text[b:]


def main():
    rows = entries()
    files = {
        "excel-xll/generated/batch_registration.h": render_batch_registration(rows),
        "excel-xll/src/udf_list.h": render_list(rows),
        "excel-xll/src/udf_u_list.h": render_u_list(rows),
        "excel-xll/generated/dispatch.c": render_dispatch(rows) + "\n",
        "excel-xll/generated/udf_wrappers.c": render_wrappers(rows) + "\n",
        "excel-xll/README.md": readme_text(rows),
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
        sys.exit("gen_excel_xll: differs from the generated text: " + ", ".join(bad))
    print(f"gen_excel_xll: {len(rows)} functions")


if __name__ == "__main__":
    main()
