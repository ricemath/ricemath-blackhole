#!/bin/sh
# Builds the MEX gateway of matlab/ into a temporary folder and runs the Octave tests of matlab/tests/.
# Usage: tools/matlab_test.sh   The debug C library must be built (cargo build -p ricemath-blackhole-capi).
# A missing octave or mkoctfile is an error, never a skip.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
for tool in octave mkoctfile; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
sh matlab/build.sh "$WORK/mex" >/dev/null || {
    echo "gate: the MEX build of matlab/ failed" >&2
    exit 1
}
unset RICEMATH_CONFIG
octave --no-gui --norc --no-history -q --eval "addpath('$WORK/mex'); addpath('$ROOT/matlab/tests'); run_tests" || {
    echo "gate: the Octave tests of matlab/ failed" >&2
    exit 1
}
echo "matlab package: tests passed"
