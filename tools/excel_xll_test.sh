#!/bin/sh
# Builds the Excel add-in excel-xll/: the host test program (Linux) and the .xll for Windows (mingw cross compiler).
# Usage: tools/excel_xll_test.sh
# The debug C library must be built (cargo build -p ricemath-blackhole-capi), for Linux and for x86_64-pc-windows-gnu.
# A missing tool is an error.
set -eu
cd "$(dirname "$0")/.."
TARGET="${CARGO_TARGET_DIR:-target}"
for tool in x86_64-w64-mingw32-gcc x86_64-w64-mingw32-objdump; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool (the mingw cross compiler)" >&2
        exit 1
    fi
done
if ! rustup target list --installed 2>/dev/null | grep -qx x86_64-pc-windows-gnu; then
    echo "gate: missing Rust target: x86_64-pc-windows-gnu" >&2
    exit 1
fi
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
SRC="excel-xll/src/core.c excel-xll/src/xlconv.c excel-xll/src/udf_settings.c excel-xll/generated/dispatch.c excel-xll/generated/udf_wrappers.c"
CFLAGS="-std=c99 -Wall -Wextra -Werror -pedantic -Iexcel-xll/src -Icapi/include"
echo "== Excel add-in: host test (same C code as the add-in; replays the reference files and spec/config_cases.tsv)"
"${CC:-cc}" $CFLAGS -D_POSIX_C_SOURCE=200809L excel-xll/tests/host_test.c $SRC \
    "$TARGET/debug/libricemath_blackhole_capi.a" -lpthread -ldl -lm -o "$WORK/host"
"$WORK/host" .
echo "== Excel add-in: README example output compared"
"$WORK/host" example > "$WORK/example.out"
python3 -I - "$WORK/example.out" <<'PY'
import re
import sys
doc = open("excel-xll/README.md").read()
block = re.search(r"<!-- example-output -->\n```text\n(.*?)```", doc, re.DOTALL)
if not block or block.group(1) != open(sys.argv[1]).read():
    sys.exit("excel-xll/README.md: the output block differs from the output of the example")
print("excel-xll example: output matches the page")
PY
echo "== Excel add-in: Windows build (x86_64-w64-mingw32), exports and registration text"
CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER=x86_64-w64-mingw32-gcc \
    nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole-capi --target x86_64-pc-windows-gnu
x86_64-w64-mingw32-gcc $CFLAGS -shared -o "$WORK/ricemath_blackhole.xll" excel-xll/src/xll.c $SRC \
    "$TARGET/x86_64-pc-windows-gnu/debug/libricemath_blackhole_capi.a" \
    -lws2_32 -luserenv -lntdll -lbcrypt -ladvapi32 -lkernel32 -lsynchronization -static-libgcc
x86_64-w64-mingw32-objdump -p "$WORK/ricemath_blackhole.xll" | grep -o 'rmx_[a-z0-9_]*\|xlAuto[A-Za-z0-9]*\|xlAddInManagerInfo12' \
    | sort -u > "$WORK/exports.txt"
"${CC:-cc}" $CFLAGS -D_POSIX_C_SOURCE=200809L excel-xll/tests/registration_dump.c $SRC \
    "$TARGET/debug/libricemath_blackhole_capi.a" -lpthread -ldl -lm -o "$WORK/regdump"
"$WORK/regdump" > "$WORK/registered.txt"
python3 -I - "$WORK/exports.txt" "$WORK/registered.txt" <<'PY'
import sys
exports = set(open(sys.argv[1]).read().split())
rows = [line.rstrip("\n").split("\t") for line in open(sys.argv[2])]
if len(rows) < 100:
    sys.exit("excel-xll: registration text has only %d rows" % len(rows))
missing = [r[0] for r in rows if r[0] not in exports]
if missing:
    sys.exit("excel-xll: registered but not exported: " + ", ".join(missing))
for needed in ("xlAutoOpen", "xlAutoClose", "xlAutoFree12", "xlAddInManagerInfo12"):
    if needed not in exports:
        sys.exit("excel-xll: missing export " + needed)
for symbol, name, types, args in rows:
    count = len(args.split(",")) if args else 0
    if types != "Q" * (count + 1) or not name.startswith("BLACKHOLE_"):
        sys.exit("excel-xll: bad registration text for " + name)
print("excel-xll: %d registered functions, all exported by the .xll" % len(rows))
PY
