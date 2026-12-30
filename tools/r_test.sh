#!/bin/sh
# Installs the R package r/ into a temporary library and runs its testthat tests.
# Usage: tools/r_test.sh <bits file>   (the bits file of the Rust calls; see wasm/examples/dump_bits.rs)
# The debug C library must be built (cargo build -p ricemath-blackhole-capi). A missing Rscript is an error.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
BITS="${1:?usage: tools/r_test.sh <bits file>}"
if ! command -v Rscript >/dev/null 2>&1; then
    echo "gate: missing tool: Rscript" >&2
    exit 1
fi
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir "$WORK/lib"
cp -R r "$WORK/r"
RMB_CAPI_INCLUDE="$ROOT/capi/include"
RMB_CAPI_LIB="${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.a"
export RMB_CAPI_INCLUDE RMB_CAPI_LIB
R CMD INSTALL --no-test-load -l "$WORK/lib" "$WORK/r" >"$WORK/install.log" 2>&1 || {
    cat "$WORK/install.log" >&2
    echo "gate: R CMD INSTALL failed" >&2
    exit 1
}
unset RICEMATH_CONFIG
RMB_REPO_ROOT="$ROOT" RMB_BITS_FILE="$BITS" R_LIBS="$WORK/lib" \
    Rscript -e 'library(testthat); library(ricemathblackhole); options(testthat.progress.max_fails = 50);
                test_dir("r/tests/testthat", package = "ricemathblackhole", load_package = "installed",
                         reporter = "summary", stop_on_failure = TRUE)'
echo "r package: testthat passed"
