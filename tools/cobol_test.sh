#!/bin/sh
# Builds the COBOL package cobol/ with GnuCOBOL and runs its test programs and its example.
# The debug C library must be built (cargo build -p ricemath-blackhole-capi). A missing cobc or cc is an error.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
for tool in cobc cc; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
LIB="${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.a"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cc -c -O1 -Wall -o "$WORK/rmbshim.o" cobol/generated/rmbshim.c
cc -c -O1 -Wall -o "$WORK/rmbenv.o" cobol/src/rmbenv.c
# Each program is linked with the dispatcher, the settings reader, the shims and the static C library.
for prog in cobol/tests/*.cob cobol/examples/*.cob; do
    [ -f "$prog" ] || continue
    name="$(basename "$prog" .cob)"
    cobc -x -free -fstatic-call -Wall -I cobol/copy -o "$WORK/$name" "$prog" cobol/generated/RMBDISP.cob \
        cobol/src/RMBENV.cob cobol/src/RMBNUM.cob "$WORK/rmbshim.o" "$WORK/rmbenv.o" "$LIB" -ldl -lpthread -lm >"$WORK/$name.log" 2>&1 || {
        cat "$WORK/$name.log" >&2
        echo "gate: cobc failed for $prog" >&2
        exit 1
    }
    # -Wall warnings are errors for the gate, except the C compiler note about _FORTIFY_SOURCE.
    if grep -v '_FORTIFY_SOURCE\|location of the previous\|command-line' "$WORK/$name.log" | grep -q 'warning'; then
        grep -v '_FORTIFY_SOURCE\|location of the previous\|command-line' "$WORK/$name.log" >&2
        echo "gate: cobc -Wall warning in $prog" >&2
        exit 1
    fi
done
export RMB_REPO_ROOT="$ROOT"
RMB_DATA_FILES="$(for f in tests/data/*.tsv; do basename "$f" .tsv; done | grep -vx plain_api | tr '\n' ' ')"
export RMB_DATA_FILES
unset RICEMATH_CONFIG
for prog in cobol/tests/*.cob; do
    name="$(basename "$prog" .cob)"
    echo "== cobol test $name"
    (cd "$WORK" && "./$name")
done
if [ -f "$WORK/EXAMPLE" ]; then
    "$WORK/EXAMPLE" > "$WORK/example.out"
    python3 -I tools/check_cobol_readme.py cobol/README.md "$WORK/example.out"
fi
echo "cobol package: tests passed"
