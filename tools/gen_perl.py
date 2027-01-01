"""Writes the generated file of the Perl package perl/ from the C header.

Usage: gen_perl.py          write the file
       gen_perl.py --check  fail when the committed file differs (the gate uses this)

File: perl/lib/Math/RiceMath/Blackhole/Functions.pm (one Perl function for each C function, and the table of
their forms) and the function list of perl/README.md between its two marker lines. Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml (read by gen_pywrap).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

BANNER = "Written by tools/gen_perl.py from capi/include/ricemath_blackhole.h. Do not edit."
TARGET = "perl/lib/Math/RiceMath/Blackhole/Functions.pm"
README = "perl/README.md"
START, END = "<!-- functions:start -->", "<!-- functions:end -->"


def page_rows():
    """{(module, short): (result words, range words)} from the tables of docs/pages/functions.md."""
    rows, module = {}, None
    for line in (ROOT / "docs" / "pages" / "functions.md").read_text().splitlines():
        m = re.match(r"## Module `(\w+)`", line)
        if m:
            module = m.group(1)
        m = re.match(r"\| `(?:(\w+)::)?(\w+)\(.*?`\s*\|\s*(.*?)\s*\|\s*(.*?)\s*\|$", line)
        if m:
            rows[(m.group(1) or module, m.group(2))] = (m.group(3), m.group(4))
    return rows


def render_functions(rows):
    page = page_rows()
    out = []
    for name, short, args, mode, flags in rows:
        module = name[: -len(short) - 1]
        spec = pw.spec_of(short)
        inputs = ", ".join((["mode_key"] if mode else []) + args) or "none"
        words = page.get((module, short))
        result = words[0] if words else spec.get("formula", short)
        out.append(f"### `{name}`")
        out.append("")
        out.append(f"- Inputs: {inputs}.")
        out.append(f"- Units: {spec.get('units', 'SI')}.")
        out.append(f"- Result: {result}.")
        if words and words[1]:
            out.append(f"- Valid inputs: {words[1]}.")
        out.append("")
    for name, args, settings in batch_rows():
        out += [f"### `{name}`", "", f"- Inputs: {', '.join(args)} (array references of equal length).",
                "- Result: an array reference of values in input order."]
        if settings:
            out.append("- Options: `settings`, as for the scalar call.")
        out += ["- Errors: an invalid element raises the same exception as the scalar call.", ""]
    return "\n".join(out)


<<<<<<< HEAD
def number_exclusions():
    """Name deferred C number forms in the format read by the Perl coverage test."""
    names = set(re.findall(r"^int32_t rm_blackhole_(\w+)\(", pw.HEADER.read_text(), re.MULTILINE))
    lines = ["## C number forms", "", "These C forms have no Perl wrapper:", ""]
    for name in sorted(names):
        plain, _, suffix = name.rpartition("_")
        if suffix in ("f32", "ratio", "i64") and plain in names:
            lines.append(f"- `{name}` (plain): the forms of this language come with its own task")
    return "\n".join(lines) + "\n"
=======
def batch_rows():
    """Read array arguments and settings flags directly from the C declarations."""
    rows = []
    for name, params in re.findall(r"^int32_t rm_blackhole_(batch_\w+)\((.*?)\);", pw.HEADER.read_text(), re.MULTILINE):
        args = [p.split()[-1] for p in params.split(", ") if p.startswith("const double*")]
        rows.append((name, args, params.startswith("const rm_blackhole_settings*")))
    return rows
>>>>>>> 9f908e60c87ebc87a93a07609358a18be96aba66


def render():
    found = pw.parse_header()
    rows = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            flags = ("with" in forms, forms["u"][0].startswith("const rm_blackhole_settings*"),
                     forms["propagate"][0].startswith("const rm_blackhole_settings*"))
            rows.append((f"{module}_{short}", short, args, mode, flags))
    out = [f"# {BANNER}", "package Math::RiceMath::Blackhole::Functions;", "use strict;", "use warnings;", "",
           "our $VERSION = '0.001';", "", "%Math::RiceMath::Blackhole::FN = (", ]
    for name, _short, args, mode, flags in rows:
        names = ", ".join(f"'{a}'" for a in args)
        bits = ", ".join(str(int(f)) for f in flags)
        out.append(f"    {name} => [ [{names}], {int(mode)}, {bits} ],")
    out += [");", ""]
    for name, short, args, mode, _flags in rows:
        spec = pw.spec_of(short)
        sig = (["$mode_key"] if mode else []) + [f"${a}" for a in args]
        out.append(f"# {spec.get('formula', short)}. Units: {spec.get('units', 'SI')}.")
        out.append(f"# {name}({', '.join(sig)}, {{ std_dev => ..., settings => ..., correlation => ... }})")
        out.append(f"sub Math::RiceMath::Blackhole::{name} {{ return Math::RiceMath::Blackhole::_invoke( '{name}', @_ ) }}")
        out.append("")
    out += ["%Math::RiceMath::Blackhole::BATCH = (", ]
    for name, args, settings in batch_rows():
        names = ", ".join(f"'{a}'" for a in args)
        out.append(f"    {name} => [ [{names}], {int(settings)} ],")
    out += [");", ""]
    for name, _args, _settings in batch_rows():
        out.append(f"sub Math::RiceMath::Blackhole::{name} {{ return Math::RiceMath::Blackhole::_invoke_batch( '{name}', @_ ) }}")
        out.append("")
    out += ["1;", ""]
<<<<<<< HEAD
    return "\n".join(out), len(rows), render_functions(rows) + "\n" + number_exclusions()
=======
    return "\n".join(out), len(rows) + len(batch_rows()), render_functions(rows)
>>>>>>> 9f908e60c87ebc87a93a07609358a18be96aba66


def main():
    text, count, section = render()
    path = ROOT / TARGET
    readme = ROOT / README
    page = readme.read_text() if readme.is_file() else ""
    if START not in page or END not in page:
        sys.exit(f"gen_perl: {README} needs the lines {START} and {END}")
    head, rest = page.split(START, 1)
    new_page = head + START + "\n\n" + section + "\n" + END + rest.split(END, 1)[1]
    if "--check" in sys.argv:
        if not path.is_file() or path.read_text() != text:
            sys.exit("gen_perl: differs from the generated text: " + TARGET)
        if page != new_page:
            sys.exit("gen_perl: differs from the generated text: the function list of " + README)
        print(f"gen_perl: {count} functions match the header")
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)
    readme.write_text(new_page)
    print(f"gen_perl: {count} functions")


main()
