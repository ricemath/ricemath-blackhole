"""Writes the generated files of the COBOL package cobol/ from the C header.

Usage: gen_cobol.py          write the files
       gen_cobol.py --check  fail when a committed file differs (the gate uses this)

Input: capi/include/ricemath_blackhole.h. Files:
  cobol/copy/RMBCONST.cpy        constants of the header (status codes, warning kinds)
  cobol/copy/RMBLIST.cpy         table of the functions: name, inputs, mode key, forms
  cobol/generated/RMBDISP.cob    the program RMBDISP: one CALL for each function and form
  cobol/generated/rmbshim.c      C shims for the forms that take a struct by value (the `_u` forms)
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADER = ROOT / "capi" / "include" / "ricemath_blackhole.h"
MODULES = ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit")
BANNER = "Written by tools/gen_cobol.py from capi/include/ricemath_blackhole.h. Do not edit."
FORMS = {"plain": 1, "with": 2, "u": 3, "propagate": 4}


def parse():
    """{base name: {form: [(ctype, pname)]}} in header order; settings_ functions are not here."""
    text = HEADER.read_text()
    found = {}
    for name, params in re.findall(r"^int32_t rm_blackhole_(\w+)\((.*?)\);", text, re.MULTILINE):
        if name.startswith("settings_") or (name.endswith(("_f32", "_ratio", "_i64"))
                and any(t in params for t in ("float", "rm_ratio", "int64_t"))):
            continue
        form = "plain"
        for suffix, key in (("_propagate", "propagate"), ("_u", "u"), ("_with", "with")):
            if name.endswith(suffix):
                name, form = name[: -len(suffix)], key
                break
        plist = []
        for p in params.split(", "):
            m = re.match(r"(.*?)(\w+)$", p.strip())
            if m is None:
                sys.exit(f"gen_cobol: cannot read parameter {p!r} in {name}")
            plist.append((m.group(1).strip(), m.group(2)))
        found.setdefault(name, {})[form] = plist
    return found


def defines():
    return re.findall(r"^#define (RM_BLACKHOLE_\w+) (\d+)$", HEADER.read_text(), re.MULTILINE)


BY_NAME = {
    "mode_key": "BY REFERENCE RMB-MODE-KEY",
    "mode_key_len": "BY VALUE RMB-MODE-LEN",
    "values": "BY REFERENCE RMB-X(1)",
    "std_devs": "BY REFERENCE RMB-SD(1)",
    "correlation": "BY REFERENCE RMB-CORR(1)",
    "gradient": "BY REFERENCE RMB-GRAD(1)",
    "len": "BY VALUE RMB-LEN",
    "out_len": "BY VALUE RMB-LEN",
}
BY_TYPE = {
    "rm_blackhole_uncertain*": "BY REFERENCE RMB-UOUT",
    "rm_blackhole_detail*": "BY REFERENCE RMB-DETAIL",
}


def one_arg(name, ctype, p, counts):
    """The USING text of one parameter, or None when the shim takes it from a table."""
    batch = name.startswith("batch_")
    if ctype.startswith("const rm_blackhole_settings"):
        return "BY REFERENCE RMB-SETTINGS"
    if p in BY_NAME:
        return BY_NAME[p]
    if ctype == "double" and p != "out":
        counts[0] += 1
        return f"BY VALUE RMB-X({counts[0]})"
    if ctype == "rm_blackhole_measured":
        return None
    if ctype == "const double*" and batch:
        counts[1] += 1
        return f"BY REFERENCE RMB-BV{counts[1]}(1)"
    if ctype == "double*":
        return "BY REFERENCE RMB-BOUT(1)" if batch else "BY REFERENCE RMB-OUT-VALUE"
    if ctype in BY_TYPE:
        return BY_TYPE[ctype]
    sys.exit(f"gen_cobol: unknown parameter {ctype} {p} in {name}")


def call_args(name, plist):
    """The USING lines of one CALL."""
    counts = [0, 0]
    got = [one_arg(name, t, p, counts) for t, p in plist]
    return [g for g in got if g is not None]


def suffix_of(form):
    return {"plain": "", "with": "_with", "u": "_u", "propagate": "_propagate"}[form]


def arity(forms):
    plain = forms.get("plain") or forms.get("with")
    n = sum(1 for t, p in plain if t == "double")
    batch = sum(1 for t, p in plain if t == "const double*")
    return (batch or n), any(p == "mode_key" for t, p in plain)


def render_disp(found):
    o = ["*> " + BANNER, "IDENTIFICATION DIVISION.", "PROGRAM-ID. RMBDISP.", "DATA DIVISION.",
         "WORKING-STORAGE SECTION.", "01 RMB-I PIC 9(4) COMP-5.", "01 RMB-J PIC 9(4) COMP-5.", "LINKAGE SECTION.",
         "COPY RMBCALL.", "PROCEDURE DIVISION USING RMB-CALL.", "MAIN-PARA.",
         "    MOVE 0 TO RMB-STATUS", "    MOVE 0 TO RMB-NARGS", "    MOVE 0 TO RMB-HAS-MODE",
         "    PERFORM VARYING RMB-I FROM 1 BY 1 UNTIL RMB-I > 8",
         "        MOVE RMB-X(RMB-I) TO RMB-MV(RMB-I)", "        MOVE RMB-SD(RMB-I) TO RMB-MS(RMB-I)",
         "    END-PERFORM",
         "    IF RMB-CORR-GIVEN = 0",
         "        PERFORM VARYING RMB-I FROM 1 BY 1 UNTIL RMB-I > 64",
         "            MOVE 0 TO RMB-CORR(RMB-I)", "        END-PERFORM",
         "    END-IF",
         "    EVALUATE RMB-FN-NAME"]
    for name, forms in found.items():
        n, mode = arity(forms)
        o.append(f'    WHEN "{name}"')
        o.append(f"        MOVE {n} TO RMB-NARGS")
        o.append(f"        MOVE {int(mode)} TO RMB-HAS-MODE")
        o.append("        IF RMB-CORR-GIVEN = 0")
        o.append("            PERFORM VARYING RMB-J FROM 1 BY 1 UNTIL RMB-J > RMB-NARGS")
        o.append("                COMPUTE RMB-I = (RMB-J - 1) * RMB-NARGS + RMB-J")
        o.append("                MOVE 1 TO RMB-CORR(RMB-I)")
        o.append("            END-PERFORM")
        o.append("        END-IF")
        o.append("        EVALUATE RMB-FORM")
        for form, plist in forms.items():
            args = call_args(name, plist)
            if form == "u":
                target = f"rmcb_{name}_u"
                # the shim takes the pairs (value, std_dev) as one table
                pos = 0
                if plist[0][0].startswith("const rm_blackhole_settings"):
                    pos = 1
                if any(p == "mode_key" for t, p in plist):
                    pos += 2
                args.insert(pos, "BY REFERENCE RMB-MEAS(1)")
            else:
                target = f"rm_blackhole_{name}{suffix_of(form)}"
            o.append(f"        WHEN {FORMS[form]}")
            o.append(f'            CALL "{target}" USING')
            for a in args:
                o.append(f"                {a}")
            o.append("                RETURNING RMB-STATUS")
            o.append("            END-CALL")
        o.append("        WHEN OTHER")
        o.append("            MOVE 1000 TO RMB-STATUS")
        o.append("        END-EVALUATE")
    o += ["    WHEN OTHER", "        MOVE 1001 TO RMB-STATUS", "    END-EVALUATE", "    GOBACK.", "END PROGRAM RMBDISP.", ""]
    return "\n".join(o)


def render_shim(found):
    c = ["/* " + BANNER + " */", '#include "../../capi/include/ricemath_blackhole.h"', "",
         "/* COBOL cannot pass a struct by value: these shims take the pairs (value, std_dev) as a table. */"]
    for name, forms in found.items():
        if "u" not in forms:
            continue
        plist = forms["u"]
        decl, call, n = [], [], 0
        for t, p in plist:
            if t == "rm_blackhole_measured":
                if n == 0:
                    decl.append("const rm_blackhole_measured* in")
                call.append(f"in[{n}]")
                n += 1
            else:
                decl.append(f"{t} {p}")
                call.append(p)
        c.append(f"int32_t rmcb_{name}_u({', '.join(decl)})")
        c.append(f"{{ return rm_blackhole_{name}_u({', '.join(call)}); }}")
    return "\n".join(c) + "\n"


def render_const():
    o = ["*> " + BANNER]
    for name, val in defines():
        o.append(f"78 {name.replace('_', '-')} VALUE {val}.")
    return "\n".join(o) + "\n"


def render_list(found):
    o = ["*> " + BANNER, "*> One entry for each function: name, inputs, mode key, forms (with, u, propagate)."]
    o.append(f"01 RMB-LIST-COUNT PIC 9(4) VALUE {len(found)}.")
    o.append("01 RMB-LIST-DATA.")
    for name, forms in found.items():
        n, mode = arity(forms)
        flags = "".join(str(int(f in forms)) for f in ("plain", "with", "u", "propagate"))
        o.append(f'    05 FILLER PIC X(64) VALUE "{name}".')
        o.append(f'    05 FILLER PIC X(6) VALUE "{n}{int(mode)}{flags}".')
    o.append("01 RMB-LIST REDEFINES RMB-LIST-DATA.")
    o.append(f"    05 RMB-ENTRY OCCURS {len(found)}.")
    o.append("        10 RMB-E-NAME PIC X(64).")
    o.append("        10 RMB-E-NARGS PIC 9.")
    o.append("        10 RMB-E-MODE PIC 9.")
    o.append("        10 RMB-E-PLAIN PIC 9.")
    o.append("        10 RMB-E-WITH PIC 9.")
    o.append("        10 RMB-E-U PIC 9.")
    o.append("        10 RMB-E-PROP PIC 9.")
    return "\n".join(o) + "\n"


def doc_rows():
    """{function: (description, range)} from the tables of docs/pages/functions.md."""
    rows = {}
    for line in (ROOT / "docs" / "pages" / "functions.md").read_text().splitlines():
        m = re.match(r"\| `(\w+)\(.*?\)` \| (.*?) \| (.*?) \|", line)
        if m:
            rows.setdefault(m.group(1), (m.group(2), m.group(3)))
    return rows


def spec_units(short):
    path = ROOT / "spec" / "functions" / f"{short}.yaml"
    if path.is_file():
        m = re.search(r'^units: "?(.*?)"?$', path.read_text(), re.MULTILINE)
        if m:
            return m.group(1)
    return "SI"


def render_functions_md(found):
    docs = doc_rows()
    out = []
    for module in MODULES:
        names = [n for n in found if n.startswith(module + "_")]
        if not names:
            continue
        out.append(f"### Module `{module}`")
        out.append("")
        for name in names:
            short = name[len(module) + 1:]
            forms = found[name]
            plain = forms.get("plain") or forms["with"]
            args = [p for t, p in plain if t == "double" and p != "out"]
            if any(p == "mode_key" for t, p in plain):
                args.insert(0, "mode_key")
            desc, rng = docs.get(short, ("", ""))
            have = ["plain"] + [f for f in ("with", "u", "propagate") if f in forms and f != "plain"]
            line = f"- `{name}` ({', '.join(args)}): {desc}. Range: {rng or 'see the page of the function'}. "
            line += f"Units: {spec_units(short)}. Result: a number (an error status when the input is wrong). Forms: {', '.join(have)}."
            out.append(line.replace(" .", "."))
        out.append("")
    batch = [n for n in found if n.startswith("batch_")]
    if batch:
        out.append("### Batch calls")
        out.append("")
        for name in batch:
            out.append(f"- `{name}`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).")
        out.append("")
    return "\n".join(out)


START, END = "<!-- functions:start -->", "<!-- functions:end -->"


def readme_text(found):
    path = ROOT / "cobol" / "README.md"
    text = path.read_text() if path.is_file() else f"{START}\n{END}\n"
    a, b = text.index(START), text.index(END)
    return text[: a + len(START)] + "\n" + render_functions_md(found) + "\n" + text[b:]


def main():
    found = parse()
    if not found:
        sys.exit("gen_cobol: no function found in the header")
    files = {
        "cobol/copy/RMBCONST.cpy": render_const(),
        "cobol/copy/RMBLIST.cpy": render_list(found),
        "cobol/generated/RMBDISP.cob": render_disp(found),
        "cobol/generated/rmbshim.c": render_shim(found),
    }
    if (ROOT / "cobol" / "README.md").is_file():
        files["cobol/README.md"] = readme_text(found)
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
        sys.exit("gen_cobol: differs from the generated text: " + ", ".join(bad))
    print(f"gen_cobol: {len(found)} functions")


main()
