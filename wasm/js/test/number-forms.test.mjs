import assert from "node:assert/strict";
import fs from "node:fs";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { test } from "node:test";
import * as bh from "../index.js";
import { EXAMPLES } from "./number-form-examples.js";

const root = new URL("../../../", import.meta.url);
const camel = (name) => name.replace(/_(\w)/g, (_, c) => c.toUpperCase());
const index = fs.readFileSync(new URL("docs/number-forms.tsv", root), "utf8").trim().split("\n");
const columns = index.shift().split("\t");
const rows = index.map((line) => Object.fromEntries(line.split("\t").map((c, i) => [columns[i], c])));
const suffixes = { f32: "F32", ratio: "Ratio", integer: "I64" };
const wasm = fs.readFileSync(process.env.BLACKHOLE_WASM ?? new URL("target/wasm32-unknown-unknown/release/ricemath_blackhole_wasm.wasm", root));
await bh.init(wasm);

function outcome(call) {
  try { return { value: call() }; }
  catch (error) {
    assert.ok(error instanceof bh.BlackholeError);
    return { error: error.kind };
  }
}

function compare(got, expected, label) {
  if (got.value && typeof got.value === "object") {
    assert.equal(typeof got.value.num, "bigint");
    assert.equal(typeof got.value.den, "bigint");
    assert.ok(got.value.den > 0n);
    assert.ok(Math.abs(Number(got.value.num) / Number(got.value.den) - expected.value) <= Math.abs(expected.value) * 1e-12, label);
  } else {
    assert.deepEqual(got, expected, label);
  }
}

test("each index form is callable or has a technical reason on the page", () => {
  const page = fs.readFileSync(new URL("wasm/js/README.md", root), "utf8");
  for (const row of rows) {
    const name = camel(row.function.replace(/_with$/, ""));
    for (const [column, suffix] of Object.entries(suffixes)) {
      if (row[column] === "-") continue;
      const form = bh[row.module]?.[name + suffix];
      assert.ok(typeof form === "function" || page.includes(`\`${row.module}::${row.function}\``), `${row.module}::${row.function} ${column}`);
      if (typeof form === "function") {
        assert.ok(EXAMPLES.some((e) => e.module === row.module && e.function === row.function), "each form has an oracle example");
      }
    }
  }
  for (const [mod, specs] of Object.entries(bh.FUNCTIONS)) {
    for (const [name, spec] of Object.entries(specs)) {
      const row = rows.find((r) => r.module === mod && r.function === spec.rust);
      for (const [column, suffix] of Object.entries(suffixes)) {
        assert.equal(typeof bh[mod][name + suffix] === "function", row[column] !== "-", "a dash excludes the form");
      }
    }
  }
});

test("every form agrees with its plain example, including named calls and settings", () => {
  const settings = new bh.Settings();
  try {
    for (const example of EXAMPLES) {
      const name = camel(example.function.replace(/_with$/, ""));
      const spec = bh.FUNCTIONS[example.module][name];
      const module = bh[example.module];
      const head = example.mode ? [settings.yaml().match(/quasinormal_mode:\n\s+set: (\w+)/)[1]] : [];
      const tail = example.function.endsWith("_with") ? [{ settings }] : [];
      for (const [column, suffix] of Object.entries(suffixes)) {
        const fn = module[name + suffix];
        if (fn === undefined) continue;
        let inputs, plainInputs;
        if (column === "f32") inputs = plainInputs = example.values.map(Math.fround);
        else if (column === "ratio") {
          inputs = example.ratios.map(([n, d], i) => d === "1" && i % 2 === 0 ? BigInt(n) : { num: BigInt(n), den: BigInt(d) });
          plainInputs = example.values;
        } else {
          inputs = example.integers.map(BigInt);
          plainInputs = inputs.map(Number);
        }
        const label = `${example.module}.${name}${suffix}${tail.length ? " with settings" : ""}`;
        const expected = outcome(() => module[name](...head, ...plainInputs, ...tail));
        if (column === "f32" && "value" in expected) {
          expected.value = Math.fround(expected.value);
          if (!Number.isFinite(expected.value)) {
            assert.throws(() => fn(...head, ...inputs, ...tail), bh.BlackholeError, label);
            continue;
          }
        }
        compare(outcome(() => fn(...head, ...inputs, ...tail)), expected, label);
        const named = Object.fromEntries(spec.args.map((a, i) => [a, inputs[i]]));
        if (head.length) named.mode = head[0];
        compare(outcome(() => fn(named, ...tail)), expected, label + " named");
      }
    }
  } finally { settings.free(); }
});

test("integer precision, zero denominators, type and range errors are explicit", () => {
  const bad = (f, kind, argument) => assert.throws(f, (e) => e instanceof bh.BlackholeError && e.kind === kind && e.argument === argument);
  const large = (1n << 53n) + 1n;
  for (const input of [large, { num: large, den: 1n }, { num: large * 2n, den: 2n }]) {
    bad(() => bh.kerr.gravitationalRadiusRatio(input), "OutOfRange", "mass_msun");
  }
  bad(() => bh.kerr.gravitationalRadiusI64(large), "OutOfRange", "mass_msun");
  bad(() => bh.kerr.gravitationalRadiusRatio({ num: 1n, den: 0n }), "OutOfRange", "mass_msun");
  for (const input of [1n << 63n, -(1n << 63n) - 1n, { num: 1n, den: 1n << 63n }]) {
    bad(() => bh.kerr.gravitationalRadiusRatio(input), "OutOfRange", "mass_msun");
  }
  for (const input of [1, null, { num: 1, den: 2n }, { num: 1n }]) {
    bad(() => bh.kerr.gravitationalRadiusRatio(input), "BadArgument", "mass_msun");
  }
  bad(() => bh.kerr.gravitationalRadiusF32(2 ** 128), "NotFinite", "mass_msun");
  bad(() => bh.kerr.gravitationalRadiusF32({ value: 1 }), "BadArgument", "mass_msun");
  assert.equal(bh.kerr.gravitationalRadiusRatio({ num: -2n, den: -2n }), bh.kerr.gravitationalRadius(1));
  assert.equal(bh.kerr.gravitationalRadiusRatio({ num: -(1n << 63n), den: -(1n << 63n) }), bh.kerr.gravitationalRadius(1));
  assert.equal(bh.kerr.gravitationalRadiusRatio(large + 1n), bh.kerr.gravitationalRadius(Number(large + 1n)));
  assert.equal(bh.kerr.gravitationalRadiusRatio((1n << 63n) - 1024n), bh.kerr.gravitationalRadius(Number((1n << 63n) - 1024n)));
  bad(() => bh.kerr.horizonRadiusRgRatio(-(1n << 63n)), "OutOfRange", "spin");
  const before = bh.memoryBytes();
  for (let i = 0; i < 2000; i++) {
    bh.kerr.horizonRadiusRgRatio({ num: 1n, den: 2n });
    bh.kerr.horizonRadiusRgF32(0.5);
    try { bh.kerr.horizonRadiusRgRatio(2n); } catch { /* expected */ }
  }
  assert.equal(bh.memoryBytes(), before, "number forms return their work memory after calls and errors");
});


test("the Number types page examples produce their documented output", () => {
  const page = fs.readFileSync(new URL("wasm/js/README.md", root), "utf8").split("## Number types\n")[1];
  const source = /```js\n([\s\S]*?)```/.exec(page)[1]
    .replace('"@ricemath/blackhole"', JSON.stringify(new URL("../index.js", import.meta.url).href))
    .replace("await load();", 'await load(await (await import("node:fs/promises")).readFile(process.env.BLACKHOLE_WASM));');
  const expected = /Output:\n\n```text\n([\s\S]*?)```/.exec(page)[1];
  const run = spawnSync(process.execPath, ["--input-type=module", "--eval", source], {
    encoding: "utf8", timeout: 10000,
    env: { ...process.env, BLACKHOLE_WASM: process.env.BLACKHOLE_WASM ?? fileURLToPath(new URL("target/wasm32-unknown-unknown/release/ricemath_blackhole_wasm.wasm", root)) },
  });
  assert.equal(run.status, 0, run.stderr);
  assert.equal(run.stdout, expected);
});
