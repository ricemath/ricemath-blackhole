"""Checks that the output of the example of cobol/README.md is the output on the page.

Usage: check_cobol_readme.py <README.md> <output file of the example>
The page has the mark <!-- example-output --> and, after it, a fenced block of text.
"""
import re
import sys
from pathlib import Path

page = Path(sys.argv[1]).read_text()
got = Path(sys.argv[2]).read_text()
m = re.search(r"<!-- example-output -->\s*```text\n(.*?)```", page, re.DOTALL)
if not m:
    sys.exit("check_cobol_readme: no <!-- example-output --> block in the page")
if m.group(1).rstrip("\n") != got.rstrip("\n"):
    sys.exit(f"check_cobol_readme: the page shows\n{m.group(1)}\nbut the example gives\n{got}")
print("check_cobol_readme: the example output is the output of the page")
