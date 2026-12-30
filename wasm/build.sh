#!/bin/sh
# Builds the wasm file. The .wasm file is never in git. A missing Rust target is an error.
# The last line of the output is the path of the file.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.cargo/bin:$PATH"
if ! rustup target list --installed 2>/dev/null | grep -qx wasm32-unknown-unknown; then
    echo "wasm/build.sh: missing Rust target: wasm32-unknown-unknown" >&2
    exit 1
fi
nice -n 10 cargo build --offline --locked -j 2 --release -p ricemath-blackhole-wasm --target wasm32-unknown-unknown
echo "${CARGO_TARGET_DIR:-target}/wasm32-unknown-unknown/release/ricemath_blackhole_wasm.wasm"
