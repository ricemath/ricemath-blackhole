#!/usr/bin/env bash
# Gate of the PHP package php/: made files, php -l, and the test programs of php/tests/.
# A missing php is the only reason for SKIPPED. Every other fault is an error.
set -euo pipefail
command -v php >/dev/null 2>&1 || { echo "SKIPPED: PHP: php is not installed, nothing was tested"; exit 0; }
here="${BASH_SOURCE[0]%/*}"
[ "$here" = "${BASH_SOURCE[0]}" ] && here=.
cd "$here/.."
ROOT="$(pwd)"

if ! php -r 'exit(PHP_VERSION_ID >= 80200 ? 0 : 1);'; then
    echo "gate: PHP is older than 8.2: $(php -r 'echo PHP_VERSION;')" >&2
    exit 1
fi
if ! php -r 'exit(extension_loaded("ffi") ? 0 : 1);'; then
    echo "gate: the PHP extension ffi is not loaded" >&2
    exit 1
fi

echo "== PHP: made files"
python3 -I tools/gen_php.py --check

echo "== PHP: build of the C library"
nice -n 10 cargo build --release --offline --locked -j 2 -p ricemath-blackhole-capi
LIB="${CARGO_TARGET_DIR:-$ROOT/target}/release/libricemath_blackhole_capi.so"
[ -f "$LIB" ] || { echo "gate: no library file: $LIB" >&2; exit 1; }
mkdir -p target/php

# The replay data is tests/data/*.tsv of the repository: the Java step reads the same files and writes none.
echo "== PHP: php -l"
find php -name '*.php' -print0 | while IFS= read -r -d '' file; do
    php -l "$file" >/dev/null
done

echo "== PHP: tests and the example of the page"
export RICEMATH_BLACKHOLE_LIB="$LIB"
for t in coverage replay errors loader page; do
    php -d ffi.enable=1 -d error_reporting=-1 -d display_errors=1 "php/tests/$t.php"
done
echo "php package: tests passed"
