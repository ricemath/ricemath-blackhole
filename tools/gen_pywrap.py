"""Writes the function modules of python/pyrmathblackhole from the C header.

Usage: gen_pywrap.py          write the files
       gen_pywrap.py --check  fail when a committed file differs (the gate uses this)

Input: capi/include/ricemath_blackhole.h (the forms of each function), spec/functions/<name>.yaml (units,
formula, citation), tests/data/*.tsv (the first reference row of each function, for the example) and
spec/calibrations/shipped.tsv (the keys and citations of the calibration sets).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADER = ROOT / "capi" / "include" / "ricemath_blackhole.h"
PKG = ROOT / "python" / "pyrmathblackhole"
MODULES = ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit")
BANNER = "Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."


def parse_header():
    """Returns {module: {name: {form: [parameter, ...]}}}; a form is plain, with, u or propagate."""
    text = HEADER.read_text()
    found = {}
    for name, params in re.findall(r"^int32_t rm_blackhole_(\w+)\((.*?)\);", text, re.MULTILINE):
        if name.startswith(("settings_", "batch_")) or (name.endswith(("_f32", "_ratio", "_i64")) and any(t in params for t in ("float", "rm_ratio", "int64_t"))):
            continue
        form = "plain"
        for suffix, key in (("_propagate", "propagate"), ("_u", "u"), ("_with", "with")):
            if name.endswith(suffix):
                name, form = name[: -len(suffix)], key
                break
        module = next((m for m in MODULES if name.startswith(m + "_")), None)
        if module is None:
            sys.exit(f"gen_pywrap: no module for {name}")
        found.setdefault(module, {}).setdefault(name[len(module) + 1:], {})[form] = params.split(", ")
    return found


def number_exclusions(prefix):
    """Return the page section naming C-only number forms for another language."""
    names = [name for name, params in re.findall(
        r"^int32_t rm_blackhole_(\w+)\((.*?)\);", HEADER.read_text(), re.MULTILINE)
        if name.endswith(("_f32", "_ratio", "_i64"))
        and any(t in params for t in ("float", "rm_ratio", "int64_t"))]
    reason = "the forms of this language come with its own task"
    return "\n## C number forms\n\n" + "\n".join(
        f"{prefix}{name}`: {reason}" for name in names) + "\n"


def python_args(params):
    """The Python arguments of a plain form: (names, takes a mode key)."""
    names, mode = [], False
    for p in params:
        pname = p.split()[-1].lstrip("*")
        if p.startswith("const rm_blackhole_settings*") or pname in ("out", "detail", "mode_key_len"):
            continue
        if pname == "mode_key":
            mode = True
            continue
        names.append(pname)
    return names, mode


def spec_of(short):
    path = ROOT / "spec" / "functions" / f"{short}.yaml"
    out = {}
    if path.is_file():
        for line in path.read_text().splitlines():
            m = re.match(r'(\w+): "?(.*?)"?$', line)
            if m:
                out[m.group(1)] = m.group(2).replace('\\"', '"')
    return out


def reference_rows():
    """The first row of each function in tests/data: {name: (inputs, value)}."""
    rows = {}
    for path in sorted((ROOT / "tests" / "data").glob("*.tsv")):
        if path.stem == "plain_api":  # the pins of tests/plain_api.rs
            continue
        for line in path.read_text().splitlines():
            cells = line.split("\t")
            rows.setdefault(cells[0], [c for c in cells[1:] if c != ""])
    return rows


def render_module(module, funcs, refs):
    out = [f'"""Functions of the module `{module}`. {BANNER}"""', "from __future__ import annotations", "",
           "from collections.abc import Mapping", "from typing import Any", "",
           "from ._call import Fn, Measured, QnmMode, Settings, Uncertain, invoke", ""]
    uses_mode = any(python_args(f["plain"])[1] for f in funcs.values())
    if not uses_mode:
        out[6] = "from ._call import Fn, Measured, Settings, Uncertain, invoke"
    names = sorted(funcs)
    out.append("__all__ = [" + ", ".join(f'"{n}"' for n in names) + "]")
    for short in names:
        forms = funcs[short]
        args, mode = python_args(forms["plain"])
        spec = spec_of(short)
        flags = (f'{len(args)}, {mode}, {"with" in forms}, '
                 f'{forms["u"][0].startswith("const rm_blackhole_settings*")}, '
                 f'{forms["propagate"][0].startswith("const rm_blackhole_settings*")}')
        out += ["", "", f'_{short} = Fn("{module}_{short}", {flags})', "", ""]
        sig = [f"{a}: float | Measured" for a in args]
        if mode:
            sig.insert(0, "mode_key: QnmMode | str")
        sig += ["*", "settings: Settings | Mapping[str, Any] | None = None",
                "correlation: list[list[float]] | None = None"]
        head = f"def {short}("
        out.append(head + ", ".join(sig) + ") -> float | Uncertain:")
        doc = [f'    """{spec.get("formula", short)}.', ""]
        doc.append(f'    Units: {spec.get("units", "SI")}.')
        if "range" in spec:
            doc.append(f'    Range: {spec["range"]}.')
        doc.append(f'    Source: {spec.get("citation", "see spec/functions")}.')
        doc.append("    A plain number gives a float. A `Measured` argument gives an `Uncertain` result")
        doc.append("    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.")
        key = f"{short}:" if mode else short
        ref_key = next((k for k in refs if k.startswith(key)), None) if mode else short
        ref = refs.get(ref_key)
        call_args = list(args)
        if ref and len(ref) > len(args):
            vals = ref[: len(args)]
            shown = ", ".join(f"{n}={float(v)!r}" for n, v in zip(args, vals))
            if mode:
                shown = '"' + str(ref_key).split(":")[1] + '", ' + shown
            doc += ["", "    Example:", f"        >>> {module}.{short}({shown})", f"        {float(ref[len(args)]):.6g}"]
        else:
            doc += ["", "    Example:", f"        >>> {module}.{short}(" + ", ".join(f"{n}=1.0" for n in args) + ")"]
        doc.append('    """')
        out += [d.replace("\\", "/") for d in doc]
        mk = "mode_key" if mode else "None"
        out.append(f"    return invoke(_{short}, settings, [{', '.join(call_args)}], {mk}, correlation)")
    return "\n".join(out) + "\n"


def render_calibrations():
    keys, rows = [], {}
    for line in (ROOT / "spec" / "calibrations" / "shipped.tsv").read_text().splitlines()[1:]:
        cells = line.split("\t")
        if cells[0] not in rows:
            rows[cells[0]] = cells[5]
            keys.append(cells[0])
    qnm = [k for k in keys if re.fullmatch(r"berti06_l\d_m\d_n\d", k)]
    out = [f'"""The calibration sets that the library ships. {BANNER}"""', "from __future__ import annotations", "",
           "import enum", "", '__all__ = ["CITATIONS", "QNM_MODES", "QnmMode"]', "", "CITATIONS: dict[str, str] = {"]
    out += [f"    {k!r}: {rows[k]!r}," for k in sorted(keys)]
    out += ["}", "", "", "class QnmMode(str, enum.Enum):", '    """Keys of the quasinormal mode sets of `remnant`."""', ""]
    out += [f'    {k.upper()} = "{k}"' for k in qnm]
    out += ["", "", "QNM_MODES = (" + ", ".join(f"QnmMode.{k.upper()}" for k in qnm) + ",)"]
    return "\n".join(out) + "\n"


def main():
    found = parse_header()
    refs = reference_rows()
    files = {PKG / f"{m}.py": render_module(m, found[m], refs) for m in MODULES}
    files[PKG / "_calibrations.py"] = render_calibrations()
    bad = [p for p, t in files.items() if not p.is_file() or p.read_text() != t]
    if "--check" in sys.argv:
        if bad:
            sys.exit("gen_pywrap: differs from the generator output: " + ", ".join(str(p.relative_to(ROOT)) for p in bad))
        print("gen_pywrap: python modules match the header")
        return
    for p in bad:
        p.write_text(files[p])
    print(f"gen_pywrap: wrote {len(bad)} files")


if __name__ == "__main__":
    main()
