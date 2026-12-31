#!/bin/sh
# Builds the npm package files; the WebAssembly artifact is never tracked in git.
set -eu
cd "$(dirname "$0")/.."
WASM_NPM_FILE="$(sh wasm/build.sh | tail -n 1)"
cp "$WASM_NPM_FILE" wasm/js/blackhole.wasm
cp LICENSE-MIT LICENSE-APACHE NOTICE wasm/js/
echo "wasm/build-npm.sh: prepared wasm/js/blackhole.wasm and licence files"
