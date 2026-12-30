#!/bin/sh
# Builds the Java package java/ with javac (-Xlint:all -Werror) and javadoc (doclint), then runs the test programs.
# The debug C library must be built (cargo build -p ricemath-blackhole-capi). A missing Java 22 tool is an error.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
for tool in java javac javadoc; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
LIB="${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.so"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
SRC="$(find java/src java/generated -name '*.java')"
# shellcheck disable=SC2086
javac --release 22 -Xlint:all -Werror -d "$WORK/classes" $SRC
# shellcheck disable=SC2086
javadoc -quiet -Xdoclint:all -Werror --release 22 -d "$WORK/doc" $SRC
# shellcheck disable=SC2046
javac --release 22 -Xlint:all -Werror -cp "$WORK/classes" -d "$WORK/tests" $(find java/test -name '*.java')
for t in ReplayTest ErrorsTest CoverageTest ConfigCasesTest UncertainTest PageTest; do
    java --enable-native-access=ALL-UNNAMED "-Dricemath.blackhole.lib=$LIB" "-Drepo.root=$ROOT" \
        -cp "$WORK/classes:$WORK/tests" "com.ricemath.blackhole.$t"
done
echo "java package: tests passed"
