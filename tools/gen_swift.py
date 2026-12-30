"""Write the Swift wrapper files of swift/ from the C header.

Usage: gen_swift.py          write the files
       gen_swift.py --check  fail when a committed file differs (swift/gate.sh uses this)

Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml (formula and units).
Output: swift/Sources/RiceMathBlackhole/ (generated files), the replay table of the tests, and
the function table of swift/README.md between two marker comments.
"""
import re
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADER = ROOT / "capi" / "include" / "ricemath_blackhole.h"
SRC = "swift/Sources/RiceMathBlackhole/"
TESTS = "swift/tests/RiceMathBlackholeTests/"
PAGE = ROOT / "swift" / "README.md"
BEGIN = "<!-- functions -->"
END = "<!-- end functions -->"
MODULES = ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit")
BANNER = "// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h."
SKIP = ("out", "detail", "mode_key_len")
SETTINGS_ROWS = (
    "- `Settings()` and `Settings.defaults()`: the settings with the defaults of the library.",
    "- `settings.get(key)`: a `Measured` with the value and the standard deviation of one setting.",
    "- `settings.set(key, value:, stdDev:)` and `settings.set(key, numerator:, denominator:)`: "
    "change one setting (an exact fraction in the second form).",
    "- `settings.setNamed(key, setKey:)`: set a setting to a named set of values.",
    "- `settings.applyYaml(text)` and `settings.applyEnvironment(environment)`: apply a YAML text "
    "or the variables `RICEMATH_BLACKHOLE_*`; the result is the number of settings used.",
    "- `settings.yaml()`, `settings.fingerprint()` and `settings.validate()`: write the settings "
    "as YAML, give a number for the same settings, and check them.",
    "- `Settings.infoCount()` and `Settings.info(index)`: the number of settings and the "
    "description of one (key, unit, citation, locator, text, exact).",
)


@dataclass(frozen=True)
class Func:
    """One function of the header with its forms."""

    module: str
    short: str
    args: tuple[str, ...]
    mode: bool
    forms: dict[str, tuple[str, ...]]

    @property
    def full(self) -> str:
        """Return the name with the module."""
        return f"{self.module}_{self.short}"

    def settings_in(self, form: str) -> bool:
        """Return true when the C function of a form takes a settings pointer."""
        return self.forms[form][0].startswith("const rm_blackhole_settings*")


@dataclass(frozen=True)
class Batch:
    """One batch function of the header."""

    short: str
    inputs: tuple[str, ...]
    has_settings: bool


def pname(param: str) -> str:
    """Return the name of a C parameter."""
    return param.split()[-1].lstrip("*")


def header_text() -> str:
    """Read the C header."""
    return HEADER.read_text(encoding="utf-8")


def split_name(name: str) -> tuple[str, str]:
    """Split a C function name into the base name and the form."""
    for suffix, form in (("_propagate", "propagate"), ("_u", "u"), ("_with", "with")):
        if name.endswith(suffix):
            return name[: -len(suffix)], form
    return name, "plain"


def parse() -> tuple[list[Func], list[Batch]]:
    """Read the functions and the batch functions of the header."""
    found: dict[tuple[str, str], dict[str, tuple[str, ...]]] = {}
    batches = []
    pattern = re.compile(r"^int32_t rm_blackhole_(\w+)\((.*?)\);", re.MULTILINE)
    for name, params in pattern.findall(header_text()):
        plist = tuple(params.split(", "))
        if name.startswith("batch_"):
            base, form = split_name(name[6:])
            names = [pname(p) for p in plist]
            inputs = tuple(names[1 if form == "with" else 0 : names.index("len")])
            batches.append(Batch(base, inputs, form == "with"))
        elif not name.startswith("settings_"):
            base, form = split_name(name)
            module = next((m for m in MODULES if base.startswith(m + "_")), "")
            found.setdefault((module, base[len(module) + 1 :]), {})[form] = plist
    funcs = []
    for (module, short), forms in sorted(found.items(), key=lambda kv: (MODULES.index(kv[0][0]), kv[0][1])):
        names = [pname(p) for p in forms["plain"] if not p.startswith("const rm_blackhole_settings*")]
        args = tuple(n for n in names if n not in (*SKIP, "mode_key"))
        funcs.append(Func(module, short, args, "mode_key" in names, forms))
    return funcs, batches


def spec_of(short: str) -> dict[str, str]:
    """Read the formula and the units of a function from its spec file."""
    path = ROOT / "spec" / "functions" / f"{short}.yaml"
    out: dict[str, str] = {}
    if path.is_file():
        for line in path.read_text(encoding="utf-8").splitlines():
            match = re.match(r'(\w+): "?(.*?)"?$', line)
            if match:
                out[match.group(1)] = match.group(2).replace('\\"', '"')
    return out


def doc_of(short: str) -> str:
    """Return the doc comment text of a function."""
    spec = spec_of(short)
    return f"{spec.get('formula', short)}. Units: {spec.get('units', 'SI')}."


def camel(name: str) -> str:
    """Return a lowerCamelCase name from an upper snake case name."""
    words = [w.lower() for w in name.split("_") if w not in ("ERROR", "UNCERTAIN")]
    text = words[0] + "".join(w.capitalize() for w in words[1:])
    return "internalError" if text == "internal" else text


def render_kinds() -> str:
    """Return the text of Kinds.swift."""
    rows = re.findall(r"^#define RM_BLACKHOLE_(\w+) (\d+)$", header_text(), re.MULTILINE)
    cases = [f"    case {camel(n)} = {v}" for n, v in rows if n != "OK" and not n.startswith("WARNING_")]
    lines = [BANNER, "", "/// The functions of the C library.", "public enum Blackhole {}", "",
             "/// The kind of an error.", "public enum BlackholeErrorKind: Int32, Sendable {", *cases,
             "    /// A status code that this version does not know.", "    case unknownStatus = -1", "}"]
    return "\n".join(lines) + "\n"


def signature(leading: list[str], params: list[str], ret: str, name: str) -> str:
    """Return the first line of a Swift function."""
    return f"    public static func {name}({', '.join(leading + params)}) throws -> {ret} {{"


def tail(f: Func, with_mode: bool) -> list[str]:
    """Return the Swift parameters that the function adds to the settings."""
    return [f"_ modeKey: String"] if with_mode and f.mode else []


def render_plain(f: Func, form_with: bool) -> list[str]:
    """Return the Double and the Float function of one plain form."""
    cname = f"rm_blackhole_{f.full}" + ("_with" if form_with else "")
    lead = ["_ settings: Settings"] if form_with else []
    params = [f"_ {a}: Double" for a in f.args]
    cargs = ", ".join((["settings.pointer"] if form_with else []) + ["keyPointer, keyCount"] * f.mode + list(f.args))
    call = f"{cname}({cargs}, &out, &detail)"
    if f.mode:
        call = f"Support.withBytes(modeKey) {{ keyPointer, keyCount in {call} }}"
    out = [f"    /// {doc_of(f.short)}", signature(lead + tail(f, True), params, "Double", f.full),
           "        var out = 0.0", "        var detail = rm_blackhole_detail()",
           f"        let status = {call}", "        try Support.check(status, detail)", "        return out", "    }", ""]
    fargs = ", ".join((["settings"] if form_with else []) + ["modeKey"] * f.mode + [f"Double({a})" for a in f.args])
    out += [signature(lead + tail(f, True), [f"_ {a}: Float" for a in f.args], "Float", f.full),
            f"        let result: Double = try {f.full}({fargs})", "        return Float(result)", "    }", ""]
    return out


def render_uncertain(f: Func, form: str, with_settings: bool) -> list[str]:
    """Return one function of the form _u or _propagate."""
    c_settings = f.settings_in(form)
    cname = f"rm_blackhole_{f.full}_{form}"
    lead = ["_ settings: Settings"] if with_settings else []
    lead += tail(f, True)
    first = ["settings.pointer" if with_settings else "nil"] if c_settings else []
    keyed = ["keyPointer, keyCount"] if f.mode else []
    if form == "u":
        params = [f"_ {a}: Measured" for a in f.args]
        cargs = ", ".join(first + keyed + [f"Support.measured({a})" for a in f.args])
        call = f"{cname}({cargs}, &out, &detail)"
        body = ["        var out = rm_blackhole_uncertain()"]
        ret, last = "Uncertain", "        return Support.uncertain(out)"
        pre: list[str] = []
    else:
        params = ["_ values: [Double]", "_ stdDevs: [Double]", "_ correlation: [Double]? = nil"]
        cargs = ", ".join(first + keyed + ["p[0]", "p[1]", "p[2]", "g.baseAddress", "&out", "&detail"])
        call = (f"Support.withArrays([values, stdDevs, correlation]) {{ p in\n"
                f"            gradient.withUnsafeMutableBufferPointer {{ g in {cname}({cargs}) }}\n        }}")
        pre = [f"        try Support.checkPropagate(values, stdDevs, correlation, count: {len(f.args)})"]
        body = ["        var out = rm_blackhole_uncertain()",
                f"        var gradient = [Double](repeating: 0, count: {len(f.args)})"]
        ret, last = "Propagated", "        return Propagated(result: Support.uncertain(out), gradient: gradient)"
    if f.mode and form == "u":
        call = f"Support.withBytes(modeKey) {{ keyPointer, keyCount in {call} }}"
    if f.mode and form == "propagate":
        call = call.replace("Support.withArrays", "Support.withBytes(modeKey) { keyPointer, keyCount in Support.withArrays", 1) + " }"
    suffix = " With a standard deviation." if form == "u" else " With a matrix of correlation."
    return [f"    /// {doc_of(f.short)}{suffix}", signature(lead, params, ret, f"{f.full}_{form}"), *pre, *body,
            "        var detail = rm_blackhole_detail()", f"        let status = {call}",
            "        try Support.check(status, detail)", last, "    }", ""]


def render_module(module: str, funcs: list[Func]) -> str:
    """Return the text of one Functions_<module>.swift file."""
    out = [BANNER, "import CRiceMathBlackhole", "", f"extension Blackhole {{ // module {module}"]
    for f in funcs:
        if f.module != module:
            continue
        out += render_plain(f, False)
        if "with" in f.forms:
            out += render_plain(f, True)
        for form in ("u", "propagate"):
            if form in f.forms:
                out += render_uncertain(f, form, False)
                if f.settings_in(form):
                    out += render_uncertain(f, form, True)
    out.append("}")
    return "\n".join(out) + "\n"


def render_batch(batches: list[Batch], funcs: list[Func]) -> str:
    """Return the text of Batch.swift."""
    out = [BANNER, "import CRiceMathBlackhole", "", "extension Blackhole {"]
    for b in batches:
        short = next((f.full for f in funcs if f.short == b.short), b.short)
        lead = ["_ settings: Settings"] if b.has_settings else []
        params = [f"_ {a}: [Double]" for a in b.inputs]
        cname = f"rm_blackhole_batch_{b.short}" + ("_with" if b.has_settings else "")
        names = ", ".join(f'"{a}"' for a in b.inputs)
        cargs = ", ".join((["settings.pointer"] if b.has_settings else [])
                          + [f"p[{i}]" for i in range(len(b.inputs))] + ["count", "o.baseAddress", "count", "&detail"])
        out += [f"    /// Batch call of {short}: one result for each row of the arrays.",
                signature(lead, params, "[Double]", f"batch_{b.short}"),
                f"        try Support.checkBatch([{names}], [{', '.join(b.inputs)}])",
                f"        let count = {b.inputs[0]}.count", "        var out = [Double](repeating: 0, count: count)",
                "        var detail = rm_blackhole_detail()",
                f"        let status = Support.withArrays([{', '.join(b.inputs)}]) {{ p in",
                f"            out.withUnsafeMutableBufferPointer {{ o in {cname}({cargs}) }}", "        }",
                "        try Support.check(status, detail)", "        return out", "    }", ""]
    out.append("}")
    return "\n".join(out) + "\n"


def render_replay(funcs: list[Func]) -> str:
    """Return the text of ReplayTable.swift."""
    out = [BANNER, "import RiceMathBlackhole", "",
           "struct ReplayCall: Sendable {", "    let inputs: Int",
           "    let double: @Sendable (String, [Double]) throws -> Double",
           "    let float: @Sendable (String, [Double]) throws -> Double", "}", "",
           "enum ReplayTable {", "    static let calls: [String: ReplayCall] = ["]
    for f in funcs:
        mode = "mode, " if f.mode else ""
        dargs = ", ".join(f"a[{i}]" for i in range(len(f.args)))
        fargs = ", ".join(f"Float(a[{i}])" for i in range(len(f.args)))
        out += [f'        "{f.short}": ReplayCall(', f"            inputs: {len(f.args)},",
                f"            double: {{ mode, a in try Blackhole.{f.full}({mode}{dargs}) }},",
                f"            float: {{ mode, a in Double(try Blackhole.{f.full}({mode}{fargs})) }}),"]
    return "\n".join([*out, "    ]", "}"]) + "\n"


def table_row(f: Func) -> str:
    """Return the page line of one function."""
    args = ", ".join((["modeKey"] if f.mode else []) + list(f.args))
    forms = ["Double", "Float"] + (["settings"] if "with" in f.forms else [])
    forms += [f"_{k}" for k in ("u", "propagate") if k in f.forms]
    return f"- `{f.full}({args})` ({', '.join(forms)}): {doc_of(f.short)} Result: `Double`."


def render_table(funcs: list[Func], batches: list[Batch]) -> str:
    """Return the function table of the page."""
    out = []
    for module in MODULES:
        out += [f"### Module `{module}`", ""]
        out += [table_row(f) for f in funcs if f.module == module]
        out.append("")
    out += ["### Batch calls", ""]
    for b in batches:
        ins = ", ".join(b.inputs)
        form = " (settings)" if b.has_settings else ""
        out.append(f"- `batch_{b.short}({ins})`{form}: one result for each row of the arrays; "
                   f"the arrays have the same length. {doc_of(b.short)} Result: `[Double]`.")
    out += ["", "### Settings", "", *SETTINGS_ROWS, ""]
    return "\n".join(out)


def render_page(funcs: list[Func], batches: list[Batch]) -> str:
    """Return the page with a new function table."""
    text = PAGE.read_text(encoding="utf-8")
    start, stop = text.find(BEGIN), text.find(END)
    if start < 0 or stop < start:
        message = "gen_swift: swift/README.md needs the two marker comments of the function table"
        sys.exit(message)
    return text[: start + len(BEGIN)] + "\n\n" + render_table(funcs, batches) + "\n" + text[stop:]


def main() -> None:
    """Write the files, or compare them with --check."""
    funcs, batches = parse()
    files = {SRC + "Kinds.swift": render_kinds(), SRC + "Batch.swift": render_batch(batches, funcs),
             TESTS + "ReplayTable.swift": render_replay(funcs), "swift/README.md": render_page(funcs, batches)}
    for module in MODULES:
        files[f"{SRC}Functions_{module}.swift"] = render_module(module, funcs)
    bad = []
    for rel, text in files.items():
        path = ROOT / rel
        if "--check" in sys.argv:
            if not path.is_file() or path.read_text(encoding="utf-8") != text:
                bad.append(rel)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
    if bad:
        message = "gen_swift: differs from the generated text: " + ", ".join(bad)
        sys.exit(message)
    sys.stdout.write(f"gen_swift: {len(funcs)} functions, {len(batches)} batch calls\n")


main()
