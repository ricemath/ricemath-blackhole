#!/usr/bin/env bash
# Builds the C library, then builds and tests the Swift package with warnings as errors, and runs the page example.
# A missing swift is the only reason to skip. Every other fault is an error.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v swift >/dev/null 2>&1 || { echo "SKIPPED: Swift: swift is not installed, nothing was tested"; exit 0; }
ROOT="$PWD"
LIBDIR="$ROOT/target/release"
SCRATCH="$ROOT/target/swift"
mkdir -p "$SCRATCH"

echo "== Swift: made files"
python3 -I tools/gen_swift.py --check

echo "== Swift: C library"
nice -n 10 cargo build --release --offline --locked -p ricemath-blackhole-capi
test -f "$LIBDIR/libricemath_blackhole_capi.so" || { echo "swift gate: no C library file" >&2; exit 1; }

FLAGS=(--package-path swift --scratch-path "$SCRATCH" -Xswiftc -warnings-as-errors
    -Xlinker -L"$LIBDIR" -Xlinker -rpath -Xlinker "$LIBDIR")

echo "== Swift: tests (the replay data is tests/data, the data of the Java tests)"
out="$(nice -n 10 swift test "${FLAGS[@]}" 2>&1)" || { echo "$out"; echo "swift gate: swift test failed" >&2; exit 1; }
echo "$out"
if echo "$out" | grep -E "warning:|skipped|XCTSkip" >/dev/null; then
    echo "swift gate: a warning or a skipped test" >&2
    exit 1
fi
count="$(echo "$out" | sed -n 's/.*Executed \([0-9][0-9]*\) tests\{0,1\}, with 0 failures.*/\1/p' | tail -n 1)"
if [ -z "$count" ] || [ "$count" -eq 0 ]; then
    echo "swift gate: no executed XCTest test" >&2
    exit 1
fi
echo "swift tests: $count executed"

echo "== Swift: README example"
nice -n 10 swift build "${FLAGS[@]}" --product RiceMathBlackholeExample
python3 -I - "$SCRATCH/debug/RiceMathBlackholeExample" <<'PY'
import pathlib
import re
import subprocess
import sys

page = pathlib.Path("swift/README.md").read_text(encoding="utf-8")
code = re.search(r"```swift\n(import RiceMathBlackhole\n.*?)```", page, re.DOTALL)
shown = re.search(r"```text\n(.*?)```", page, re.DOTALL)
if not code or not shown:
    sys.exit("swift/README.md: no example or no output block")
source = pathlib.Path("swift/Sources/RiceMathBlackholeExample/main.swift").read_text(encoding="utf-8")
if code.group(1) != source:
    sys.exit("swift/README.md: the code block differs from swift/Sources/RiceMathBlackholeExample/main.swift")
run = subprocess.run([sys.argv[1]], capture_output=True, text=True, check=True)
if run.stdout != shown.group(1):
    sys.exit("swift/README.md: the output block differs from the output of the example:\n" + run.stdout)
print("swift example: output and code match swift/README.md")
PY
echo "swift package: tests passed"
