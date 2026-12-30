#!/bin/sh
# Builds the MEX gateway into a folder (default: a new temporary folder) and prints the folder.
# Usage: matlab/build.sh [output folder]   The debug C library must be built (cargo build -p ricemath-blackhole-capi).
# Uses GNU Octave (mkoctfile --mex); a missing tool is an error.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
if ! command -v mkoctfile >/dev/null 2>&1; then
    echo "gate: missing tool: mkoctfile" >&2
    exit 1
fi
OUT="${1:-$(mktemp -d)}"
mkdir -p "$OUT"
LIB="${RMB_CAPI_LIB:-${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.a}"
(cd "$OUT" && mkoctfile --mex -I"$ROOT/capi/include" -I"$ROOT/matlab/src" -o rmb_mex \
    "$ROOT/matlab/src/rmb_mex.c" "$ROOT/matlab/generated/table.c" "$LIB" -lpthread -ldl -lm) >&2
echo "$OUT"
