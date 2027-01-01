// Runs the Node tests of the package.
// Usage: node wasm/js/test/run.mjs <wasm file> <repository root>
// 1. api.test.js: calls, settings, errors, memory.
// 2. The JavaScript names against the public Rust functions (src/<module>.rs and wasm/src/generated.rs).
// 3. The example of wasm/js/README.md: it runs and its output is compared with the block under it.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { pathToFileURL } from "node:url";

const [wasmPath, root] = process.argv.slice(2);
const js = path.join(root, "wasm/js");
const wasm = fs.readFileSync(wasmPath);

const { run } = await import(pathToFileURL(path.join(js, "test/api.test.js")).href);
await run(wasm);
console.log("js tests: api.test.js passed");

// 2. names
const { FUNCTIONS } = await import(pathToFileURL(path.join(js, "functions.js")).href);
const camel = (s) => s.replace(/_(\w)/g, (_, c) => c.toUpperCase());
const generated = fs.readFileSync(path.join(root, "wasm/src/generated.rs"), "utf8");
const exported = new Set([...generated.matchAll(/^plain_fn!\(rmw_\w+, ricemath_blackhole::(\w+)::(\w+),/gm)].map((m) => `${m[1]}.${m[2]}`));
for (const q of ["qnm_frequency_hz", "qnm_quality_factor"]) exported.add(`remnant.${q}`);
const have = new Set();
for (const [mod, fns] of Object.entries(FUNCTIONS)) {
  const rs = fs.readFileSync(path.join(root, "src", `${mod}.rs`), "utf8");
  for (const [js_name, spec] of Object.entries(fns)) {
    assert.equal(js_name, camel(spec.rust), `${mod}.${js_name}: camelCase of the Rust name`);
    assert.match(rs, new RegExp(`pub fn ${spec.rust}\\b`), `${mod}.${spec.rust} is a public Rust function`);
    if (spec.text === undefined) assert.equal(generated.includes(`with_fn!(rmw_${mod}_${spec.rust}_with,`), spec.with, `${mod}.${spec.rust}: settings form`);
    if (spec.text === undefined) assert.equal(generated.includes(`${mod}, ${spec.rust}_u, `), spec.u !== null, `${mod}.${spec.rust}: _u form`);
    have.add(`${mod}.${spec.rust}`);
  }
}
assert.deepEqual([...have].sort(), [...exported].sort(), "every exported function has a JavaScript name");
// Each public function of the crate that the wasm file exports has a JavaScript name: the other direction.
for (const mod of Object.keys(FUNCTIONS)) {
  const rs = fs.readFileSync(path.join(root, "src", `${mod}.rs`), "utf8");
  for (const m of rs.matchAll(/^pub fn (\w+)\(/gm)) {
    const n = m[1];
    if (/_(u|with|propagate|budget)$/.test(n) || n.endsWith("_batch")) continue;
    assert.ok(have.has(`${mod}.${n}`), `public Rust function ${mod}::${n} has a JavaScript name`);
  }
}
console.log(`js tests: ${have.size} JavaScript names match the Rust functions`);

// 3. Stage the artifact supplied by the gate for the default-loading README example.
const bundled = path.join(js, "blackhole.wasm");
if (path.resolve(wasmPath) !== path.resolve(bundled)) fs.copyFileSync(wasmPath, bundled);
// The example
const readme = fs.readFileSync(path.join(js, "README.md"), "utf8");
assert.ok(readme.includes("<!-- user-page -->"), "user page mark");
const code = /```js\n(import \{ load,[\s\S]*?)```/.exec(readme);
const want = /Output:\n\n```text\n([\s\S]*?)```/.exec(readme);
assert.ok(code && want, "example and output block");
const dir = fs.mkdtempSync(path.join(os.tmpdir(), "blackhole-js-"));
const src = code[1]
  .replace('"@ricemath/blackhole"', JSON.stringify(pathToFileURL(path.join(js, "index.js")).href));
const file = path.join(dir, "example.mjs");
fs.writeFileSync(file, src);
const r = spawnSync(process.execPath, [file], { encoding: "utf8" });
assert.equal(r.status, 0, `example failed: ${r.stderr}`);
assert.equal(r.stdout, want[1], "output of the README example");
console.log("js tests: README example output matches");

// Number forms use the same artifact that passed the plain API tests.
process.env.BLACKHOLE_WASM = wasmPath;
await import("./number-forms.test.mjs");
