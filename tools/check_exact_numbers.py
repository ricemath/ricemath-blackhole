"""Gate step: a decimal literal in the code of src/ must be exact (spec/exact.md section 2).

Python standard library only. Run with `python3 -I tools/check_exact_numbers.py`;
`--self-test` runs the built-in cases.
"""
import re
import sys
from decimal import Decimal
from fractions import Fraction
from pathlib import Path

SOURCES = ("spec/constants.tsv", "spec/settings.tsv", "spec/calibrations/shipped.tsv")
MASK = re.compile(
    r'r(#*)"(?:.|\n)*?"\1|"(?:\\(?:.|\n)|[^"\\])*"|//[^\n]*|/\*'
    r"|'(?:\\[^']*|[^\\'\n])'|'[A-Za-z_]\w*",
)
TOKEN = re.compile(
    r"[A-Za-z_]\w*"
    r"|0[xob][0-9A-Fa-f_]+(?:[iu]\w*)?"
    r"|\d[\d_]*(?:\.(?![.A-Za-z_])[\d_]*)?(?:[eE][+-]?[\d_]+)?(?:[A-Za-z]\w*)?"
)


def code_only(text):
    """Return the source with comments, strings, characters and lifetimes replaced by spaces."""
    out, start = [], 0
    while match := MASK.search(text, start):
        out.append(text[start:match.start()])
        end = match.end()
        if match.group() == "/*":
            depth = 1
            while depth and end < len(text):
                pair = text[end:end + 2]
                if pair == "/*":
                    depth, end = depth + 1, end + 2
                elif pair == "*/":
                    depth, end = depth - 1, end + 2
                else:
                    end += 1
        out.append("".join(c if c == "\n" else " " for c in text[match.start():end]))
        start = end
    return "".join(out) + text[start:]


def decimal_tokens(masked):
    """Yield (offset, text, value) for each decimal literal of masked code."""
    for match in TOKEN.finditer(masked):
        token, start = match.group(), match.start()
        if not token[0].isdigit() or token[:2].lower() in ("0x", "0o", "0b"):
            continue
        before = masked[max(0, start - 2):start]
        if before.endswith(".") and not before.endswith(".."):
            continue  # tuple index
        body = re.fullmatch(r"([\d_]+(?:\.[\d_]*)?(?:[eE][+-]?[\d_]+)?)([A-Za-z]\w*)?", token)
        if not body:
            continue
        number, suffix = body.group(1).replace("_", ""), body.group(2)
        if suffix and suffix not in ("f32", "f64"):
            continue
        if not (suffix or "." in number or "e" in number.lower()):
            continue
        yield start, token, Decimal(number)


def exact_in_binary(value):
    den = Fraction(value).denominator
    return den & (den - 1) == 0


def power_of_ten(value):
    return value == value.to_integral_value() and value >= 1 and re.fullmatch(
        r"1(?:0*)", str(int(value))) is not None


def table_numbers(root):
    numbers = set()
    for name in SOURCES:
        path = Path(root, name)
        if not path.is_file():
            continue
        for cell in re.split(r"[\t\n]", path.read_text()):
            cell = cell.strip()
            try:
                numbers.add(float(cell))
            except ValueError:
                if re.fullmatch(r"[+-]?\d+/\d+", cell) and int(cell.split("/")[1]):
                    numbers.add(float(Fraction(cell)))
    return numbers


def check_text(text, name, numbers):
    """Return the list of messages for one source text."""
    lines = text.split("\n")
    cut = next((i for i, l in enumerate(lines) if l.strip() == "#[cfg(test)]"), len(lines))
    text = "\n".join(lines[:cut])
    lines = lines[:cut]
    masked = code_only(text)
    offsets, total = [], 0
    for line in lines:
        offsets.append(total)
        total += len(line) + 1
    inside, skip = False, set()
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith("// exact-ok-begin:"):
            inside = True
        elif stripped.startswith("// exact-ok-end"):
            inside = False
        elif inside or re.search(r"//\s*exact-ok:\s*\S", line):
            skip.add(i)
    problems = []
    for start, token, value in decimal_tokens(masked):
        line_no = masked.count("\n", 0, start)
        if line_no in skip or exact_in_binary(value) or power_of_ten(value):
            continue
        if float(value) in numbers:
            continue
        problems.append(f"{name}:{line_no + 1}: decimal literal {token} is not exact; "
                        "write exact::ratio(p, q) or a number of a source (spec/exact.md)")
    return problems


def self_test():
    good = {
        "exact in binary": "fn f() -> f64 { 0.5 + 2.0 + 1.5 + 0.125 + 1e3 }",
        "power of ten": "const A: f64 = 1e44;",
        "integers": "fn f() { let a = 5; let b = 0x1e3; let c = 0b11; let d = 7u8; let e = 1_000; }",
        "tuple index": "fn f(p: (f64, (f64, f64))) -> f64 { p.0 + p.1.0 }",
        "range": "fn f() { for _ in 1..2 {} for _ in 0..=3 {} }",
        "method on integer": "fn f() -> i32 { 1.max(2) }",
        "string continuation": 'const S: &str = "a 1.1 \\\n 2.2";',
        "comment": "// 0.3333333333333333\nfn f() {}",
        "block comment": "/* 0.1 /* 0.2 */ 0.3 */ fn f() {}",
        "string": 'fn f() -> &\'static str { "0.1 and 0.2" }',
        "char and lifetime": "fn f<'a>(x: &'a str) -> char { '0' }",
        "tolerance mark": "fn f() { let t = 0.1; } // exact-ok: x\nfn g() { let t = 0.1; // exact-ok: x\n}",
        "block mark": "// exact-ok-begin: gen\nconst T: [f64; 1] = [0.1];\n// exact-ok-end",
        "unit tests": "fn f() {}\n#[cfg(test)]\nmod t { fn g() { let a = 0.1; } }",
        "float suffix exact": "fn f() { let a = 2f64; let b = 1_0.5; }",
        "source number": "fn f() { let a = 6.7e-11; }",
    }
    bad = {
        "decimal": ("fn f() { let a = 0.3333333333333333; }", "0.3333333333333333"),
        "exponent": ("fn f() { let a = 2.5e-3; }", "2.5e-3"),
        "underscore": ("fn f() { let a = 1_000.1; }", "1_000.1"),
        "float suffix": ("fn f() { let a = 3f64; let b = 0.1f64; }", "0.1f64"),
        "negative power": ("fn f() { let a = 1e-7; }", "1e-7"),
        "after range": ("fn f() { for _ in 0..1 {}; let a = 0.2; }", "0.2"),
        "mark without reason": ("fn f() { let a = 0.1; } // exact-ok:", "0.1"),
    }
    numbers = {6.7e-11}
    failed = ["should pass: " + label for label, text in good.items()
              if check_text(text, "t.rs", numbers)]
    for label, (text, literal) in bad.items():
        problems = check_text(text, "t.rs", numbers)
        if len(problems) != 1 or literal not in problems[0] or not problems[0].startswith("t.rs:1:"):
            failed.append("should fail: " + label)
    if "3f64" in "".join(check_text("fn f() { let a = 3f64; }", "t.rs", numbers)):
        failed.append("3f64 is exact in binary")
    if failed:
        sys.exit("check_exact_numbers self-test failed: " + "; ".join(failed))
    print("check_exact_numbers: self-test passed")


def main(argv):
    if "--self-test" in argv:
        self_test()
        return
    root = Path(__file__).resolve().parent.parent
    numbers = table_numbers(root)
    problems = []
    if "--file" in argv:  # check one file (used by the tests)
        path = Path(argv[argv.index("--file") + 1])
        problems = check_text(path.read_text(), str(path), numbers)
        if problems:
            sys.exit("\n".join(problems))
        print("check_exact_numbers: ok")
        return
    for path in sorted(Path(root, "src").rglob("*.rs")):
        problems += check_text(path.read_text(), path.relative_to(root).as_posix(), numbers)
    if problems:
        sys.exit("\n".join(problems))
    print("check_exact_numbers: ok")


main(sys.argv[1:])
