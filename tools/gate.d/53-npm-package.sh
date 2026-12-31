# Given a built archive, installation elsewhere loads the bundled wasm without a build step.
step "WebAssembly: installed npm archive"
sh wasm/build-npm.sh
nice -n 10 cargo run --offline --locked -j 2 --release --quiet -p ricemath-blackhole-wasm --example dump_bits -- . > target/npm-fixture-results.tsv
node tools/wasm_replay.mjs wasm/js/blackhole.wasm target/npm-fixture-results.tsv .
RICEMATH_BLACKHOLE_RESULTS="$PWD/target/npm-fixture-results.tsv" node --test wasm/tests/package.mjs
