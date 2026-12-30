"""Write the generated files of the PHP package php/ from the C header.

Usage: gen_php.py          write the files
       gen_php.py --check  fail when a committed file differs (php/gate.sh uses this)

Files: php/src/declarations.h, php/src/Blackhole.php, php/src/Kind.php, php/src/WarningKind.php
and the function table of php/README.md (between two marker comments).
Input: capi/include/ricemath_blackhole.h and spec/functions/<name>.yaml.
"""

import re
import sys
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADER = ROOT / "capi" / "include" / "ricemath_blackhole.h"
SRC = ROOT / "php" / "src"
README = ROOT / "php" / "README.md"
MODULES = ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit")
BANNER = "Written by tools/gen_php.py from capi/include/ricemath_blackhole.h. DO NOT EDIT."
BEGIN = "<!-- functions -->"
END = "<!-- end functions -->"
HIDDEN = ("out", "detail", "len", "out_len", "mode_key_len", "gradient")
VECTORS = ("values", "std_devs", "correlation")
SETTINGS_ROWS = {
    "settings_size": ("Settings::defaults", "the size of the settings block (internal)"),
    "settings_align": ("Settings::defaults", "the alignment of the settings block (internal)"),
    "settings_default": ("Settings::defaults", "makes the default settings"),
    "settings_get": ("Settings::get", "reads one setting: `Measured` (value, deviation)"),
    "settings_set": ("Settings::set", "sets one setting: key, value, standard deviation"),
    "settings_set_fraction": ("Settings::setFraction", "sets an exact setting: key, num, den"),
    "settings_set_named": ("Settings::setNamed", "sets a setting to a named value"),
    "settings_apply_yaml": ("Settings::applyYaml", "applies a YAML text; gives the keys applied"),
    "settings_apply_env_text": ("Settings::applyEnvText", "applies the text of a `.env` file"),
    "settings_apply_env_var": ("Settings::applyEnv", "applies `RICEMATH_BLACKHOLE_*` variables"),
    "settings_yaml": ("Settings::yaml", "writes the settings as YAML text"),
    "settings_fingerprint": ("Settings::fingerprint", "gives the fingerprint (hex text)"),
    "settings_validate": ("Settings::validate", "checks the settings; throws `BlackholeException`"),
    "settings_info_count": ("Settings::info", "gives the number of settings (used by `info`)"),
    "settings_info": ("Settings::info", "gives key, unit, citation, locator and text"),
}


@dataclass(frozen=True)
class Func:
    """One function of the C header: the name without the prefix and the parameters."""

    name: str
    params: tuple[tuple[str, str], ...]

    @property
    def form(self) -> str:
        """Return plain, u, propagate, batch or settings."""
        names = [p[1] for p in self.params]
        if self.name.startswith("settings_"):
            return "settings"
        if self.name.startswith("batch_"):
            return "batch"
        if "values" in names:
            return "propagate"
        if any(p[0] == "rm_blackhole_measured" for p in self.params):
            return "u"
        return "plain"

    @property
    def has_settings(self) -> bool:
        """Return True when the first parameter is the settings block."""
        return bool(self.params) and self.params[0][0] == "const rm_blackhole_settings*"

    @property
    def mode(self) -> bool:
        """Return True when the function takes the key of a mode."""
        return any(p[1] == "mode_key" for p in self.params)

    @property
    def base(self) -> str:
        """Return the name without the suffixes _with, _u and _propagate."""
        name = self.name
        for suffix in ("_propagate", "_u"):
            if self.form in ("u", "propagate"):
                name = name.removesuffix(suffix)
        return name.removesuffix("_with")

    @property
    def args(self) -> list[str]:
        """Return the names of the numeric inputs."""
        skip = (*HIDDEN, "mode_key", "settings", *VECTORS)
        return [p[1] for p in self.params if p[1] not in skip]


def parse_param(text: str) -> tuple[str, str]:
    """Return (type, name) of one C parameter."""
    match = re.match(r"^(.*?)(\w+)$", text.strip())
    if match is None:
        message = f"gen_php: cannot read the parameter {text}"
        raise SystemExit(message)
    return match.group(1).replace(" *", "*").strip(), match.group(2)


def functions() -> list[Func]:
    """Return the functions of the header, in the order of the header."""
    text = HEADER.read_text(encoding="utf-8")
    found = []
    for name, params in re.findall(r"^int32_t rm_blackhole_(\w+)\((.*?)\);", text, re.MULTILINE):
        parts = tuple(parse_param(p) for p in params.split(", "))
        found.append(Func(name, parts))
    return found


def spec_of(short: str) -> dict[str, str]:
    """Return the keys of spec/functions/<short>.yaml that this tool reads."""
    path = ROOT / "spec" / "functions" / f"{short}.yaml"
    out: dict[str, str] = {}
    if path.is_file():
        for line in path.read_text(encoding="utf-8").splitlines():
            match = re.match(r'(\w+): "?(.*?)"?$', line)
            if match:
                out[match.group(1)] = match.group(2).replace('\\"', '"')
    return out


def short_of(func: Func) -> str:
    """Return the name of the function without the module (or the batch prefix)."""
    base = func.base
    if base.startswith("batch_"):
        return base[len("batch_"):]
    for module in MODULES:
        if base.startswith(module + "_"):
            return base[len(module) + 1:]
    return base


def module_of(func: Func) -> str:
    """Return the module of a function, or batch."""
    if func.form == "batch":
        return "batch"
    base = func.base
    return next((m for m in MODULES if base.startswith(m + "_")), "settings")


def declarations() -> str:
    """Return the C declarations for FFI::cdef: no comments, no preprocessor lines."""
    text = HEADER.read_text(encoding="utf-8")
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    lines = []
    for raw in text.splitlines():
        line = raw.rstrip()
        if line.startswith("#") or line in ('extern "C" {', "}"):
            continue
        lines.append(line)
    body = re.sub(r"\n{3,}", "\n\n", "\n".join(lines)).strip()
    return f"/* {BANNER} */\n\n{body}\n"


def camel(name: str) -> str:
    """Return the Pascal case of an upper case C name."""
    return "".join(w.capitalize() for w in name.split("_"))


def kind_names() -> list[tuple[int, str]]:
    """Return (status, case name) for each error status of the header."""
    text = HEADER.read_text(encoding="utf-8")
    out: list[tuple[int, str]] = []
    seen: set[str] = set()
    for name, value in re.findall(r"^#define RM_BLACKHOLE_(\w+) (\d+)$", text, re.MULTILINE):
        if name.startswith("WARNING_") or name in ("OK", "RICEMATH_BLACKHOLE_H"):
            continue
        prefixed = name.startswith(("ERROR_", "UNCERTAIN_", "CONFIG_"))
        short = name.split("_", 1)[1] if prefixed else name
        case = camel(short)
        if case in seen:
            case = camel(name)
        seen.add(case)
        out.append((int(value), case))
    return out


def render_kind() -> str:
    """Return the source of the enum Kind."""
    cases = [f"    case {case} = {value};" for value, case in kind_names()]
    cases.insert(0, "    case LibraryNotFound = -1;")
    body = "\n".join(cases)
    return (
        f"<?php\n// {BANNER}\n\ndeclare(strict_types=1);\n\nnamespace RiceMath\\Blackhole;\n\n"
        f"/** The kind of an error: the status of the C library. */\nenum Kind: int\n{{\n{body}\n\n"
        "    /** Return the kind of a status; an unknown status is Internal. */\n"
        "    public static function fromStatus(int $status): self\n    {\n"
        "        return self::tryFrom($status) ?? self::Internal;\n    }\n}\n"
    )


def render_warning_kind() -> str:
    """Return the source of the enum WarningKind."""
    text = HEADER.read_text(encoding="utf-8")
    found = re.findall(r"^#define RM_BLACKHOLE_WARNING_(\w+) (\d+)$", text, re.MULTILINE)
    cases = "\n".join(f"    case {camel(n)} = {v};" for n, v in found)
    return (
        f"<?php\n// {BANNER}\n\ndeclare(strict_types=1);\n\nnamespace RiceMath\\Blackhole;\n\n"
        f"/** The kind of the note (warning) of an uncertain result. */\nenum WarningKind: int\n"
        f"{{\n{cases}\n}}\n"
    )


def php_params(func: Func) -> list[str]:
    """Return the PHP parameter declarations of a method."""
    out = []
    if func.has_settings:
        out.append("Settings $settings")
    if func.mode:
        out.append("string $mode_key")
    if func.form == "propagate":
        out += ["array $values", "array $std_devs", "?array $correlation = null"]
    elif func.form == "batch":
        out += [f"array ${a}" for a in func.args]
    else:
        kind = "Measured" if func.form == "u" else "float"
        out += [f"{kind} ${a}" for a in func.args]
    return out


def input_names(func: Func) -> list[str]:
    """Return the names of the inputs of a function from its plain or _u form."""
    for other in functions():
        if other.base == func.base and other.form in ("plain", "u"):
            return other.args
    message = f"gen_php: no plain form for {func.name}"
    raise SystemExit(message)


def php_call(func: Func) -> tuple[str, str]:
    """Return the return type and the body expression of a method."""
    settings = "$settings" if func.has_settings else "null"
    mode = "$mode_key" if func.mode else "null"
    head = f"'{func.name}', {settings}"
    args = ", ".join(f"${a}" for a in func.args)
    if func.form == "propagate":
        count = len(input_names(func))
        rest = f"{mode}, {count}, $values, $std_devs, $correlation"
        return "Uncertain", f"Native::propagate({head}, {rest})"
    if func.form == "batch":
        return "array", f"Native::batch({head}, [{args}])"
    if func.form == "u":
        return "Uncertain", f"Native::uncertain({head}, {mode}, [{args}])"
    return "float", f"Native::plain({head}, {mode}, [{args}])"


def doc_line(func: Func) -> str:
    """Return the one-line description of a method from the function specification."""
    spec = spec_of(short_of(func))
    text = f"{spec.get('formula', short_of(func))}. Units: {spec.get('units', 'SI')}."
    return text.replace("*/", "* /")


def render_blackhole() -> str:
    """Return the source of the class Blackhole."""
    out = [
        f"<?php\n// {BANNER}\n",
        "declare(strict_types=1);\n",
        "namespace RiceMath\\Blackhole;\n",
        ("/** One static method for each function of the C library"
         " (the C name without the prefix). */"),
        "final class Blackhole\n{",
        "    private function __construct()\n    {\n    }\n",
    ]
    for func in functions():
        if func.form == "settings":
            continue
        rtype, call = php_call(func)
        params = ", ".join(php_params(func))
        out.append(f"    /** {doc_line(func)} */")
        out.append(f"    public static function {func.name}({params}): {rtype}")
        out.append(f"    {{\n        return {call};\n    }}\n")
    out.append("}")
    return "\n".join(out) + "\n"


def cell(text: str) -> str:
    """Return text that is safe inside a table cell."""
    return text.replace("|", "\\|").replace("\n", " ")


def forms_of(group: list[Func]) -> str:
    """Return the forms of a function group."""
    names = []
    for func in group:
        if func.form == "plain":
            names.append("settings" if func.name.endswith("_with") else "plain")
        else:
            names.append("_" + func.form if func.form != "batch" else "batch")
    return ", ".join(names)


def table_row(group: list[Func]) -> str:
    """Return the table line of one function group."""
    first = group[0]
    shown = "Blackhole::" + first.base
    spec = spec_of(short_of(first))
    inputs = ", ".join(first.args) or "none"
    if first.mode:
        inputs = "mode_key (string), " + inputs
    units = spec.get("units", "SI")
    result = "float; `Uncertain` for `_u`"
    if first.form == "batch":
        result = "array of float"
    return (f"| `{shown}` | {cell(forms_of(group))} | {cell(inputs)} | {cell(units)} | "
            f"{cell(result)} |")


def render_table() -> str:
    """Return the function table of the page."""
    groups: dict[str, list[Func]] = {}
    for func in functions():
        if func.form != "settings":
            groups.setdefault(func.base, []).append(func)
    lines = ["| Function | Forms | Inputs | Units | Result |", "|---|---|---|---|---|"]
    lines += [table_row(g) for g in groups.values()]
    lines += ["", "| C function | PHP method | Use |", "|---|---|---|"]
    for name, (method, use) in SETTINGS_ROWS.items():
        lines.append(f"| `{name}` | `{method}` | {cell(use)} |")
    return "\n".join(lines)


def render_page() -> str:
    """Return the page with the table between the two markers."""
    text = README.read_text(encoding="utf-8")
    start = text.find(BEGIN)
    stop = text.find(END)
    if start < 0 or stop < start:
        message = f"gen_php: php/README.md has no {BEGIN} and {END} markers"
        raise SystemExit(message)
    return text[: start + len(BEGIN)] + "\n\n" + render_table() + "\n\n" + text[stop:]


def main() -> None:
    """Write the files, or with --check compare them."""
    files = {
        "php/src/declarations.h": declarations(),
        "php/src/Blackhole.php": render_blackhole(),
        "php/src/Kind.php": render_kind(),
        "php/src/WarningKind.php": render_warning_kind(),
        "php/README.md": render_page(),
    }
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
        message = "gen_php: differs from the generated text: " + ", ".join(bad)
        raise SystemExit(message)
    print(f"gen_php: {len(functions())} functions")


if __name__ == "__main__":
    main()
