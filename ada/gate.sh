#!/bin/sh
# Builds the Ada crate ricemath_blackhole with all warnings as errors and runs the AUnit tests.
# "sh ada/gate.sh example" runs only the check of the README example.
# A missing required tool is an error, never a skip. Run from any directory; offline.
set -eu
cd "$(dirname "$0")"
for tool in gnat gprbuild; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
# Use the installed toolchain and AUnit project without resolving an Alire index.
gprbuild -q -p -P ricemath_blackhole.gpr
if [ "${1:-}" != "example" ]; then
    gprbuild -q -p -P tests/ricemath_blackhole_tests.gpr
    ./tests/bin/run_tests
fi
# Build and run the example of README.md and compare its output with the output block of the page.
EXDIR="$(mktemp -d)"
trap 'rm -rf "$EXDIR"' EXIT
python3 -I - README.md "$EXDIR" <<'EOF2'
import re
import sys
page = open(sys.argv[1]).read()
code = re.search(r"```ada\n(.*?)```", page, re.DOTALL)
text = re.search(r"```text\n(.*?)```", page, re.DOTALL)
if not code or not text:
    sys.exit("ada/README.md: the example or its output block is missing")
open(sys.argv[2] + "/example.adb", "w").write(code.group(1))
open(sys.argv[2] + "/expected.txt", "w").write(text.group(1))
EOF2
cat > "$EXDIR/example.gpr" <<EOF2
with "$(pwd)/ricemath_blackhole.gpr";
project Example is
   for Source_Dirs use (".");
   for Object_Dir use "obj";
   for Exec_Dir use ".";
   for Main use ("example.adb");
   package Compiler is
      for Default_Switches ("Ada") use ("-gnat2022", "-gnatwa", "-gnatwe");
   end Compiler;
end Example;
EOF2
gprbuild -q -p -P "$EXDIR/example.gpr"
"$EXDIR/example" > "$EXDIR/actual.txt"
if ! cmp -s "$EXDIR/actual.txt" "$EXDIR/expected.txt"; then
    echo "ada/README.md: the output block differs from the output of the example" >&2
    exit 1
fi
echo "ada example: output matches ada/README.md"
if [ "${1:-}" != "example" ]; then
    echo "ada package: tests passed"
fi
