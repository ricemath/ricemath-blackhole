#!/usr/bin/env bash
# Builds the Kotlin package over the Java package, runs the test programs and the example of kotlin/README.md.
# A missing kotlinc is the only reason to skip. Every other fault is an error.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
ROOT="$(pwd)"
command -v kotlinc >/dev/null 2>&1 || { echo "SKIPPED: Kotlin: kotlinc is not installed, nothing was tested"; exit 0; }
for tool in java javac python3; do
    command -v "$tool" >/dev/null 2>&1 || { echo "kotlin gate: missing tool: $tool" >&2; exit 1; }
done
STDLIB="$(dirname "$(readlink -f "$(command -v kotlinc)")")/../lib/kotlin-stdlib.jar"
[ -f "$STDLIB" ] || { echo "kotlin gate: kotlin-stdlib.jar not found: $STDLIB" >&2; exit 1; }
python3 -I tools/gen_kotlin.py --check
cargo build --release --offline --locked -p ricemath-blackhole-capi
LIB="$ROOT/target/release/libricemath_blackhole_capi.so"
OUT="$ROOT/target/kotlin"
rm -rf "$OUT"
mkdir -p "$OUT/java" "$OUT/classes" "$OUT/page"
# The replay data is in tests/data; no command writes it, so the tests read the committed files.
# shellcheck disable=SC2046
javac --release 22 -d "$OUT/java" $(find java/src java/generated -name '*.java')
# shellcheck disable=SC2046
kotlinc -Werror -jvm-target 22 -cp "$OUT/java" -d "$OUT/classes" \
    $(find kotlin/src/main/kotlin kotlin/src/test/kotlin -name '*.kt')
CP="$OUT/classes:$OUT/java:$STDLIB"
run() {
    java --enable-native-access=ALL-UNNAMED -Dricemath.blackhole.lib="$LIB" -Drepo.root="$ROOT" -cp "$CP" "$@"
}
# The example of the page: the first kotlin block, run, with its output kept for the page test.
awk '/^```kotlin$/{f=1;next} /^```$/{if(f)exit} f' kotlin/README.md > "$OUT/page/Example.kt"
printf '%s\n' "$(cat "$OUT/page/Example.kt")" > "$OUT/page/Example.kt"
kotlinc -Werror -jvm-target 22 -cp "$OUT/classes:$OUT/java" -d "$OUT/page/classes" "$OUT/page/Example.kt"
run -cp "$OUT/page/classes:$CP" ExampleKt > "$OUT/page/output.txt"
for t in coverage replay errors page; do
    run TestMainKt "$t"
done
echo "kotlin package: tests passed"
