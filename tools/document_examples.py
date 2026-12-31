"""Run the Python blocks of the task guides and compare their displayed results."""

import contextlib
import io
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def block(page: str, language: str) -> str:
    """Read one fenced example; a missing or unfinished block fails the check."""
    return page.split(f"```{language}\n", 1)[1].split("```", 1)[0]


def check(page: str, label: str) -> None:
    """Run a guide's Python example and reject a different displayed result."""
    output = io.StringIO()
    with contextlib.redirect_stdout(output):
        exec(compile(block(page, "python"), label, "exec"), {})
    # Python writes a plus sign in positive exponents; Rust omits it.
    actual = re.sub(r"e\+(\d+)", r"e\1", output.getvalue())
    if actual != block(page, "text"):
        message = f"{label}: Python output differs: {actual!r}"
        raise ValueError(message)


def main() -> None:
    """Check each task page linked by the guide index."""
    sys.path.insert(0, str(ROOT / "python"))
    index = (ROOT / "docs/guide/index.md").read_text(encoding="utf-8")
    pages = set(re.findall(r"\]\(([a-z-]+\.md)\)", index))
    pages.discard("numbers-with-an-uncertainty.md")  # Its examples have their own test.
    for name in sorted(pages):
        check((ROOT / "docs/guide" / name).read_text(encoding="utf-8"), name)
    print(f"guide Python examples: {len(pages)} passed")


if __name__ == "__main__":
    main()
