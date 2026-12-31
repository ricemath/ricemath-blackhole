"""Write or check docs/validation-report.json and docs/validation-report.md.

One entry for each public function that has test data from an independent source: the number of
points, the source of the expected values, the largest relative difference and the limit of the
test.
A public function with no such data is a line of docs/validation-gaps.tsv (function, tab, reason).

Run: python3 -I tools/validation_report.py --write | --check
The largest differences come from the fixture tests: they print one line for each point when the
variable RICEMATH_VALIDATION_PRINT is set (tests/support/validation.rs).
"""
import asyncio
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REPORT_JSON = ROOT / "docs" / "validation-report.json"
REPORT_MD = ROOT / "docs" / "validation-report.md"
GAPS = ROOT / "docs" / "validation-gaps.tsv"
VARIANT = re.compile(r"(_with|_propagate|_propagate_with|_u|_u_with)$")
TESTS = ("accretion", "binary", "kerr", "orbit", "remnant", "tde", "winds")


def public_functions() -> list[str]:
    """Return the names of the public functions of src/*.rs without their call forms."""
    names: set[str] = set()
    for path in sorted((ROOT / "src").glob("*.rs")):
        text = path.read_text(encoding="utf-8")
        names.update(re.findall(r"^pub fn (\w+)", text, re.MULTILINE))
    return sorted(n for n in names if not VARIANT.search(n))


def data_points() -> dict[str, tuple[int, str]]:
    """Return, for each function name in tests/data, its number of rows and its data file stem."""
    found: dict[str, tuple[int, str]] = {}
    for path in sorted((ROOT / "tests" / "data").glob("*.tsv")):
        for line in path.read_text(encoding="utf-8").splitlines():
            name = line.split("\t")[0].split(":")[0]
            if name == "function":
                continue
            count, _ = found.get(name, (0, path.stem))
            found[name] = (count + 1, path.stem)
    return found


def read_gaps() -> dict[str, str]:
    """Read docs/validation-gaps.tsv: function, tab, reason."""
    gaps: dict[str, str] = {}
    for line in GAPS.read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#"):
            continue
        name, _, reason = line.partition("\t")
        gaps[name] = reason
    return gaps


async def _run(command: list[str], env: dict[str, str]) -> tuple[int, str, str]:
    """Run one command and return its exit code, standard output and standard error."""
    pipe = asyncio.subprocess.PIPE
    proc = await asyncio.create_subprocess_exec(
        *command, cwd=ROOT, env=env, stdout=pipe, stderr=pipe
    )
    out, err = await proc.communicate()
    return proc.returncode or 0, out.decode(), err.decode()


def measure() -> dict[str, tuple[float, float]]:
    """Run the fixture tests and return, for each function, its largest difference and limit."""
    result: dict[str, tuple[float, float]] = {}
    env = os.environ | {"RICEMATH_VALIDATION_PRINT": "1"}
    for test in TESTS:
        command = [
            "nice", "-n", "10", "cargo", "test", "-j", "2", "--offline", "--locked",
            "--test", test, "fixtures", "--", "--nocapture",
        ]
        code, out, err = asyncio.run(_run(command, env))
        if code != 0:
            sys.stderr.write(out + err)
            sys.exit(f"validation report: the fixture test {test} failed")
        for line in err.splitlines():
            if not line.startswith("VALIDATION\t"):
                continue
            _, name, diff, limit = line.split("\t")
            old = result.get(name, (0.0, 0.0))
            result[name] = (max(old[0], float(diff)), max(old[1], float(limit)))
    return result


def build() -> tuple[str, str]:
    """Return the text of the JSON file and of the Markdown file."""
    points = data_points()
    gaps = read_gaps()
    measured = measure()
    entries = []
    for name in public_functions():
        if name in gaps or name not in points:
            continue
        count, stem = points[name]
        if name not in measured:
            sys.exit(f"validation report: no measured difference for {name}")
        diff, limit = measured[name]
        entries.append({
            "function": name,
            "points": count,
            "source": f"tools/oracle/{stem}.py -> tests/data/{stem}.tsv",
            "largest_relative_difference": float(f"{diff:.2e}"),
            "limit": limit,
        })
    document = {
        "entries": entries,
        "gaps": [{"function": k, "reason": v} for k, v in sorted(gaps.items())],
    }
    text_json = json.dumps(document, indent=2, sort_keys=False) + "\n"
    lines = [
        "# Validation report",
        "",
        "Made by `tools/validation_report.py`; do not edit. Each row is a public function checked",
        "against expected values from a reference program that shares no code with the crate.",
        "The difference is relative (absolute when the expected value is 0).",
        "",
        "| Function | Points | Source | Largest difference | Limit of the test |",
        "| --- | ---: | --- | ---: | ---: |",
    ]
    lines += [
        f"| `{e['function']}` | {e['points']} | `{e['source']}` | "
        f"{e['largest_relative_difference']:.2e} | {e['limit']:.0e} |"
        for e in entries
    ]
    lines += ["", "## Functions with no test data against an independent source", ""]
    lines += [f"- `{g['function']}`: {g['reason']}" for g in document["gaps"]]
    return text_json, "\n".join(lines) + "\n"


def uncovered() -> list[str]:
    """Return the public functions with neither test data nor a line in the gap file."""
    points = data_points()
    gaps = read_gaps()
    return [n for n in public_functions() if n not in points and n not in gaps]


def main() -> None:
    """Run the tool."""
    mode = sys.argv[1] if len(sys.argv) == 2 else ""
    if mode not in ("--write", "--check"):
        sys.exit("usage: validation_report.py --write | --check")
    missing = uncovered()
    if missing:
        sys.exit("validation report: in neither file: " + ", ".join(missing))
    text_json, text_md = build()
    if mode == "--write":
        REPORT_JSON.write_text(text_json, encoding="utf-8")
        REPORT_MD.write_text(text_md, encoding="utf-8")
        return
    for path, text in ((REPORT_JSON, text_json), (REPORT_MD, text_md)):
        if not path.exists() or path.read_text(encoding="utf-8") != text:
            sys.exit(f"validation report: {path.relative_to(ROOT)} is not current")


if __name__ == "__main__":
    main()
