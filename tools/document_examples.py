"""Run the Python blocks of the task guides and compare their displayed results."""

import asyncio
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def block(page: str, language: str) -> str:
    """Read one fenced example; a missing or unfinished block fails the check."""
    return page.split(f"```{language}\n", 1)[1].split("```", 1)[0]


async def run(code: str) -> str:
    """Run a checked-in snippet with this interpreter and return its standard output."""
    task = await asyncio.create_subprocess_exec(
        sys.executable, "-I", "-c", code,
        stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.PIPE,
    )
    out, err = await task.communicate()
    if task.returncode:
        raise RuntimeError(err.decode())
    return out.decode()


def check(page: str, label: str) -> None:
    """Run a guide's Python example and reject a different displayed result."""
    code = f"import sys\nsys.path.insert(0, {str(ROOT / 'python')!r})\n"
    actual = asyncio.run(run(code + block(page, "python")))
    # Python writes a plus sign in positive exponents; Rust omits it.
    actual = re.sub(r"e\+(\d+)", r"e\1", actual)
    if actual != block(page, "text"):
        message = f"{label}: Python output differs: {actual!r}"
        raise ValueError(message)


def main() -> None:
    """Check each task page linked by the guide index."""
    index = (ROOT / "docs/guide/index.md").read_text(encoding="utf-8")
    pages = set(re.findall(r"\]\(([a-z-]+\.md)\)", index))
    pages.discard("numbers-with-an-uncertainty.md")  # Its examples have their own test.
    for name in sorted(pages):
        check((ROOT / "docs/guide" / name).read_text(encoding="utf-8"), name)
    print(f"guide Python examples: {len(pages)} passed")


if __name__ == "__main__":
    main()
