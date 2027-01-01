"""Write the Kotlin wrapper files, the list of missing calls and the function table of the page."""

import pathlib
import re
import sys
from dataclasses import dataclass, field

ROOT = pathlib.Path(__file__).resolve().parent.parent
JAVA = ROOT / "java/generated/com/ricemath/blackhole/Blackhole.java"
HEADER = ROOT / "capi/include/ricemath_blackhole.h"
OUT = ROOT / "kotlin/src/main/kotlin/com/ricemath/blackhole/kotlin"
TSV = ROOT / "kotlin/not-in-this-package.tsv"
PAGE = ROOT / "kotlin/README.md"
BEGIN = "<!-- functions -->"
END = "<!-- end functions -->"
BANNER = "// DO NOT EDIT. Written by tools/gen_kotlin.py from the Java package.\n"
TYPES = {
    "double": "Double",
    "double[]": "DoubleArray",
    "double[][]": "Array<DoubleArray>",
    "String": "String",
    "Measured": "Measured",
    "Settings": "Settings",
    "Uncertain": "Uncertain",
}
KEYWORDS = {
    "as", "break", "class", "continue", "do", "else", "false", "for", "fun", "if", "in",
    "interface", "is", "null", "object", "package", "return", "super", "this", "throw",
    "true", "try", "typealias", "typeof", "val", "var", "when", "while",
}  # fmt: skip
SIGNATURE = re.compile(r"^    public static (\S+) (\w+)\(([^)]*)\) \{$")
FUNCTION = re.compile(r"^int32_t rm_blackhole_(\w+)\(", re.MULTILINE)
KOTLIN_TYPES = ("Measured", "Uncertain", "Warning", "Settings", "BlackholeException")


@dataclass
class Variant:
    """One Java method: the result type and the list of (type, name) arguments."""

    result: str
    params: list[tuple[str, str]]


@dataclass
class Function:
    """One Java function name with its first doc line and its overloads."""

    name: str
    doc: str = ""
    variants: list[Variant] = field(default_factory=list)

    def chosen(self) -> Variant:
        """Return the overload with Settings when there is one, else the only overload."""
        for variant in self.variants:
            if variant.params and variant.params[0][0] == "Settings":
                return variant
        return self.variants[0]

    def has_settings(self) -> bool:
        """Tell if the function has a form with Settings."""
        return any(v.params and v.params[0][0] == "Settings" for v in self.variants)


def parse_java(text: str) -> dict[str, Function]:
    """Read the public static methods of the Java class."""
    found: dict[str, Function] = {}
    doc = ""
    lines = text.splitlines()
    for number, line in enumerate(lines):
        if line.strip() == "/**" and lines[number + 1].strip().startswith("* "):
            doc = lines[number + 1].strip()[2:]
        match = SIGNATURE.match(line)
        if not match:
            continue
        result, name, raw = match.groups()
        params = [tuple(p.strip().rsplit(" ", 1)) for p in raw.split(",") if p.strip()]
        function = found.setdefault(name, Function(name, doc))
        function.variants.append(Variant(result, [(p[0], p[1]) for p in params]))
    return found


def header_names() -> list[str]:
    """Read the function names of the C header without the prefix and the suffix _with."""
    names: list[str] = []
    for name in FUNCTION.findall(HEADER.read_text(encoding="utf-8")):
        short = name.removesuffix("_with")
        if short not in names:
            names.append(short)
    return names


def reason_for(name: str, java_names: set[str]) -> str | None:
    """Return why the Java package has no call for this name, or None when it has one."""
    if name.endswith(("_f32", "_ratio", "_i64")) and name not in java_names:
        return "the forms of this language come with its own task"

    if name.startswith("settings_"):
        return "Use the class Settings: it makes this call for you."
    if name.startswith("batch_"):
        return "The Java package has no call for a whole column; call the function in a loop."
    if name not in java_names:
        return "The Java package has no method for this function."
    return None


def kdoc(text: str) -> str:
    """Return a doc text that is safe inside a Kotlin comment."""
    return text.replace("/*", "/ *").replace("*/", "* /")


def kotlin_name(name: str) -> str:
    """Return a Kotlin argument name, in backticks when it is a keyword."""
    return f"`{name}`" if name in KEYWORDS else name


def kotlin_params(variant: Variant, *, settings: bool) -> list[str]:
    """Return the Kotlin argument texts of a function; Settings goes last with a default."""
    out = []
    for kind, name in variant.params:
        if kind == "Settings":
            continue
        suffix = " = null" if name == "correlation" else ""
        nullable = "?" if name == "correlation" else ""
        out.append(f"{kotlin_name(name)}: {TYPES[kind]}{nullable}{suffix}")
    if settings:
        out.append("settings: Settings? = null")
    return out


def wrapper(function: Function) -> str:
    """Return the Kotlin text of one function."""
    variant = function.chosen()
    settings = function.has_settings()
    params = kotlin_params(variant, settings=settings)
    names = [kotlin_name(n) for k, n in variant.params if k != "Settings"]
    call = (["settings"] if settings else []) + names
    out = ["/**", f" * {kdoc(function.doc)}", " *"]
    out += [f" * @param {n} the argument {n}" for k, n in variant.params if k != "Settings"]
    if settings:
        out.append(" * @param settings the settings, or null for the default settings")
    kind = "value" if variant.result == "double" else "result"
    out.extend(
        (
            f" * @return the {kind}",
            " * @throws BlackholeException when the library rejects an input",
            " */",
        ),
    )
    result = TYPES[variant.result]
    out.append(
        f"fun {function.name}({', '.join(params)}): {result} =\n"
        f"    JavaBlackhole.{function.name}({', '.join(call)})\n",
    )
    return "\n".join(out)


def blackhole_file(functions: dict[str, Function]) -> str:
    """Return the text of Blackhole.kt."""
    head = (
        BANNER
        + '@file:Suppress("ktlint", "FunctionName", "ConstructorParameterNaming")\n\n'
        + "package com.ricemath.blackhole.kotlin\n\n"
        + "import com.ricemath.blackhole.Blackhole as JavaBlackhole\n\n"
    )
    return head + "\n".join(wrapper(f) for f in functions.values())


def types_file() -> str:
    """Return the text of Types.kt."""
    out = [BANNER + "package com.ricemath.blackhole.kotlin\n"]
    for name in KOTLIN_TYPES:
        out.extend(
            (
                f"/** The class {name} of the Java package, with the same fields. */",
                f"typealias {name} = com.ricemath.blackhole.{name}\n",
            ),
        )
    return "\n".join(out)


def tsv_text(java_names: set[str]) -> str:
    """Return the text of not-in-this-package.tsv."""
    rows = []
    for name in sorted(header_names()):
        if name.endswith(("_f32", "_ratio", "_i64")) and name not in java_names:
            continue  # the tests of this language leave out the C number forms
        reason = reason_for(name, java_names)
        if reason:
            rows.append(f"{name}\t{reason}\n")
    return "".join(rows)


def cell(text: str) -> str:
    """Return a text that is safe in a table cell."""
    return text.replace("|", "\\|")


def table_row(base: Function, forms: list[str]) -> str:
    """Return one table row of the page."""
    variant = base.chosen()
    inputs = ", ".join(f"{n}: {TYPES[k]}" for k, n in variant.params if k != "Settings")
    result = TYPES[variant.result]
    cells = [f"`{base.name}`", cell(inputs), f"`{result}`", ", ".join(forms), cell(base.doc)]
    return "| " + " | ".join(cells) + " |\n"


def forms_of(functions: dict[str, Function], name: str) -> list[str]:
    """Return the forms of a function: plain, settings, _u, _propagate."""
    forms = ["plain"]
    if functions[name].has_settings():
        forms.append("settings")
    forms += [s for s in ("_u", "_propagate") if name + s in functions]
    return forms


def table_text(functions: dict[str, Function], java_names: set[str]) -> str:
    """Return the function table, one module after the other."""
    head = "| Function | Inputs | Result | Forms | Formula and units |\n|---|---|---|---|---|\n"
    out = [BEGIN + "\n"]
    module = ""
    for name, function in functions.items():
        if name.endswith(("_u", "_propagate")):
            continue
        if name.split("_")[0] != module:
            module = name.split("_")[0]
            out.append(f"\n### Module `{module}`\n\n{head}")
        out.append(table_row(function, forms_of(functions, name)))
    out.append("\n### Calls that this package does not have\n\n| Function | Reason |\n|---|---|\n")
    for line in tsv_text(java_names).splitlines():
        name, reason = line.split("\t")
        out.append(f"| `{name}` | {cell(reason)} |\n")
    out.append("\n" + END)
    return "".join(out)


def page_text(functions: dict[str, Function], java_names: set[str]) -> str:
    """Return the page with the function table between the two marks."""
    text = PAGE.read_text(encoding="utf-8")
    start = text.index(BEGIN)
    stop = text.index(END) + len(END)
    return text[:start] + table_text(functions, java_names) + text[stop:]


def outputs() -> dict[pathlib.Path, str]:
    """Return each file that this tool writes, with its text."""
    functions = parse_java(JAVA.read_text(encoding="utf-8"))
    java_names = set(functions)
    return {
        OUT / "Blackhole.kt": blackhole_file(functions),
        OUT / "Types.kt": types_file(),
        TSV: tsv_text(java_names),
        PAGE: page_text(functions, java_names),
    }


def main() -> None:
    """Write the files, or with --check compare them and fail on a difference."""
    check = "--check" in sys.argv[1:]
    bad = []
    for path, text in outputs().items():
        same = path.is_file() and path.read_text(encoding="utf-8") == text
        if check and not same:
            bad.append(str(path.relative_to(ROOT)))
        elif not check:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
    if bad:
        message = "gen_kotlin: out of date, run tools/gen_kotlin.py: " + ", ".join(bad)
        raise SystemExit(message)


if __name__ == "__main__":
    main()
