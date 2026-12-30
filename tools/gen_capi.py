"""Writes capi/include/ricemath_blackhole.h from the exports of capi/src/lib.rs.

Usage: gen_capi.py          write the header
       gen_capi.py --check  fail when the committed header differs (the gate uses this)
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "capi" / "src" / "lib.rs"
TABLE = ROOT / "capi" / "src" / "uncertain_table.rs"
BATCH = ROOT / "capi" / "src" / "batch.rs"
UNCERTAIN = ROOT / "capi" / "src" / "uncertain.rs"
HEADER = ROOT / "capi" / "include" / "ricemath_blackhole.h"

SCALARS = {"i32": "int32_t", "u32": "uint32_t", "i64": "int64_t", "u64": "uint64_t",
           "usize": "size_t", "f64": "double", "u8": "uint8_t"}


def snake(name):
    name = name.removeprefix("Rm")
    return "rm_" + re.sub(r"(?<!^)(?=[A-Z])", "_", name).lower()


def ctype(rust):
    rust = rust.strip()
    m = re.fullmatch(r"\*(const|mut) (.+)", rust)
    if m:
        inner = ctype(m.group(2))
        return f"{'const ' if m.group(1) == 'const' else ''}{inner}*"
    if rust in SCALARS:
        return SCALARS[rust]
    if re.fullmatch(r"Rm[A-Za-z]+", rust):
        return snake(rust)
    sys.exit(f"gen_capi: no C type for `{rust}`")


def doc_comment(lines, indent=""):
    """Turns the `///` lines (up to the first `# Safety` heading) into a C comment."""
    out = []
    for line in lines:
        if line.strip() == "# Safety":
            break
        out.append(line)
    while out and not out[-1].strip():
        out.pop()
    if not out:
        return ""
    body = "\n".join(f"{indent} * {t}".rstrip() for t in out)
    return f"{indent}/*\n{body}\n{indent} */\n"


def parse_struct(lines, i):
    """Reads the fields of the struct that starts at line i; returns (fields, last line)."""
    fields = []
    fdoc = []
    j = i + 1
    while lines[j].strip() != "}":
        s = lines[j].strip()
        if s.startswith("///"):
            fdoc.append(s[3:].strip())
        else:
            f = re.match(r"(?:pub )?(\w+): (.+),$", s)
            if f:
                fields.append((f.group(1), f.group(2), fdoc))
            fdoc = []
        j += 1
    return fields, j


def parse_export(lines, i):
    """Reads the export whose attribute is at line i; returns (name, args, last line)."""
    j = i + 1
    sig = ""
    while "{" not in lines[j]:
        sig += lines[j].strip() + " "
        j += 1
    sig += lines[j].split("{")[0]
    m = re.match(r'pub unsafe extern "C" fn (rm_blackhole_\w+)\((.*)\) -> i32', sig.strip(), re.DOTALL)
    if not m:
        sys.exit(f"gen_capi: cannot read the export at line {i + 2}")
    params = [p.strip() for p in m.group(2).split(",") if p.strip()]
    args = []
    for p in params:
        name, typ = p.split(":", 1)
        args.append(f"{ctype(typ)} {name.strip()}")
    return m.group(1), args, j


def macro_export(line):
    """Reads a `plain_fn!(name, path, (args))` or `with_fn!(...)` line of the exports."""
    m = re.match(r"(plain|with)_fn!\((\w+),\s*([\w:]+),\s*\(([^)]*)\),?\s*\);", line)
    if not m:
        sys.exit(f"gen_capi: cannot read the macro line `{line}`")
    kind, name, path, names = m.groups()
    args = (["const rm_blackhole_settings* settings"] if kind == "with" else [])
    args += [f"double {a.strip()}" for a in names.split(",")]
    args += ["double* out", "rm_blackhole_detail* detail"]
    rust = path.removeprefix("ricemath_blackhole::")
    what = "with the settings block of the caller" if kind == "with" else "with the default settings"
    doc = [f"The call of `{rust}` {what}. The result goes to `out`; after an error `out` is unchanged.",
           "The units are in the argument names."]
    return name, args, doc


def table_exports(text):
    """The `_u` and `_propagate` exports of the rows of capi/src/uncertain_table.rs."""
    funcs = []
    row = re.compile(r"^\s+\((\w+), \w+, (\w+), (\w+), (\w+), (\w+), (settings|nosettings), (\d+), \(([^)]*)\)\),$")
    for line in text.splitlines():
        m = row.match(line)
        if not m:
            continue
        mod, u, p, cu, cp, kind, n, names = m.groups()
        names = [a.strip() for a in names.split(",")]
        head = ["const rm_blackhole_settings* settings"] if kind == "settings" else []
        funcs.append((cu, head + [f"rm_blackhole_measured {a}" for a in names]
                      + ["rm_blackhole_uncertain* out", "rm_blackhole_detail* detail"],
                      [f"The `_u` form of `{mod}::{u}`: one measured number (value and standard deviation) for each",
                       "input, in this order: " + ", ".join(names) + ".",
                       "The value, the standard deviation and the warning (a field, never an error) go to `out`;",
                       "after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives",
                       "RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is",
                       "not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail."]))
        funcs.append((cp, head + ["const double* values", "const double* std_devs", "const double* correlation",
                                  "double* gradient", "rm_blackhole_uncertain* out", "rm_blackhole_detail* detail"],
                      [f"The `_propagate` form of `{mod}::{p}`: {n} values and {n} standard deviations, in this order:",
                       ", ".join(names) + ". `correlation` is a matrix of "
                       f"{n} by {n} doubles, row by row, or null for none.",
                       f"The gradient (the partial derivative for each input, {n} doubles) goes to the caller buffer",
                       "`gradient`. The value, the standard deviation and the warning go to `out`. After an error",
                       "`out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation",
                       "matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION."]))
    return funcs


def batch_exports(text):
    """The `batch1!` rows and the hand-written exports of capi/src/batch.rs."""
    funcs = []
    row = re.compile(r'batch1!\(\s*(\w+),\s*[\w:]+,\s*"((?:[^"\\]|\\.)*)"\s*\);', re.DOTALL)
    for m in row.finditer(text):
        doc = m.group(2).replace("\\n", "\n").split("\n")
        funcs.append((m.group(1), ["const double* spin", "size_t len", "double* out", "size_t out_len",
                                   "rm_blackhole_detail* detail"], doc))
    return funcs + scan(text.splitlines())[2]


def scan(lines):
    consts, structs, funcs = [], [], []
    pending = []
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.startswith("///"):
            pending.append(line[3:].strip())
            i += 1
            continue
        m = re.match(r"pub const (RM_BLACKHOLE_\w+): i32 = (-?\d+);", line)
        if m:
            consts.append((m.group(1), m.group(2), pending))
        m = re.match(r"pub struct (Rm\w+) \{", line)
        if m:
            fields, i = parse_struct(lines, i)
            structs.append((m.group(1), fields, pending))
        elif re.match(r"(plain|with)_fn!\(", line):
            # rustfmt may spread the invocation over several lines.
            while not line.rstrip().endswith(");"):
                i += 1
                line += " " + lines[i].strip()
            funcs.append(macro_export(re.sub(r"\(\s+", "(", re.sub(r"\s+", " ", line))))
        elif line.startswith("#[unsafe(no_mangle)]"):
            name, args, i = parse_export(lines, i)
            funcs.append((name, args, pending))
        pending = []
        i += 1
    return consts, structs, funcs


def render_struct(name, fields, d):
    c = snake(name)
    out = [doc_comment(d).rstrip("\n")]
    if any(f[0] == "_opaque" for f in fields):
        return out + [f"typedef struct {c} {c};", ""]
    out.append(f"typedef struct {c} {{")
    for fname, ftype, fd in fields:
        out.append(doc_comment(fd, "    ").rstrip("\n"))
        out.append(f"    {ctype(ftype)} {fname};")
    return out + [f"}} {c};", ""]


def generate():
    consts, structs, funcs = scan(SOURCE.read_text().splitlines())
    funcs += table_exports(TABLE.read_text())
    # The exports that are written by hand come after the macros of the table.
    by_hand = UNCERTAIN.read_text().split("uncertain_forms!(define_forms);", 1)[1]
    funcs += scan(by_hand.splitlines())[2]
    funcs += batch_exports(BATCH.read_text())
    out = ["/* Written by tools/gen_capi.py from capi/src/lib.rs. Do not edit. */",
           "#ifndef RICEMATH_BLACKHOLE_H",
           "#define RICEMATH_BLACKHOLE_H",
           "",
           "#include <stddef.h>",
           "#include <stdint.h>",
           "",
           "#ifdef __cplusplus",
           'extern "C" {',
           "#endif",
           ""]
    for name, value, d in consts:
        out.append(doc_comment(d).rstrip("\n"))
        out.append(f"#define {name} {value}")
    out.append("")
    for name, fields, d in structs:
        out += render_struct(name, fields, d)
    for name, args, d in funcs:
        out.append(doc_comment(d).rstrip("\n"))
        out.append(f"int32_t {name}(" + (", ".join(args) if args else "void") + ");")
        out.append("")
    out += ["#ifdef __cplusplus", "}", "#endif", "", "#endif", ""]
    return "\n".join(out).replace("\n\n\n", "\n\n")


def main():
    text = generate()
    if "--check" in sys.argv:
        if not HEADER.exists() or HEADER.read_text() != text:
            sys.exit("gen_capi: capi/include/ricemath_blackhole.h differs; run tools/gen_capi.py")
        print("gen_capi: header is current")
        return
    HEADER.write_text(text)
    print(f"gen_capi: wrote {HEADER.relative_to(ROOT)}")


main()
