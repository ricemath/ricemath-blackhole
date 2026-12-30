#!/usr/bin/env bash
# Builds the Visual Basic test program and example over the C# assembly, runs them, and checks the page.
# A missing dotnet is the only reason to skip. Every other fault is an error.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
ROOT="$(pwd)"
command -v dotnet >/dev/null 2>&1 || { echo "SKIPPED: Visual Basic: dotnet is not installed, nothing was tested"; exit 0; }
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1
cargo build --release --offline --locked -p ricemath-blackhole-capi
LIB="$ROOT/target/release/libricemath_blackhole_capi.so"
OUT="$ROOT/target/vb"
mkdir -p "$OUT"
rm -rf "$OUT/nosrc" "$OUT/page"
mkdir -p "$OUT/nosrc" "$OUT/page"
# The replay data is in tests/data; no command writes it, so the tests read the committed files.
for p in vb/tests/Ricemath.Blackhole.Vb.Tests.vbproj vb/example/Example.vbproj; do
    dotnet restore "$p" -p:RestoreSources="$OUT/nosrc" -v q --nologo
    dotnet build "$p" -c Release --no-restore -warnaserror -v q --nologo
done
export RMB_CAPI_LIBRARY="$LIB" RMB_REPO_ROOT="$ROOT"
dotnet run --no-build -c Release --project vb/tests/Ricemath.Blackhole.Vb.Tests.vbproj
dotnet run --no-build -c Release --project vb/example/Example.vbproj > "$OUT/page/output.txt"
# The example of the page: the first vb block and the first text block must equal the example and its output.
python3 -I - "$OUT/page/output.txt" <<'PY'
import pathlib
import re
import sys

page = pathlib.Path("vb/README.md").read_text(encoding="utf-8")
code = re.search(r"```vb\n(.*?)```", page, re.DOTALL)
out = re.search(r"```text\n(.*?)```", page, re.DOTALL)
if not code or code.group(1) != pathlib.Path("vb/example/Program.vb").read_text(encoding="utf-8"):
    sys.exit("vb/README.md: the code block differs from vb/example/Program.vb")
if not out or out.group(1) != pathlib.Path(sys.argv[1]).read_text(encoding="utf-8"):
    sys.exit("vb/README.md: the output block differs from the output of the example")
print("vb example: output matches vb/README.md")
PY
echo "visual basic package: tests passed"
