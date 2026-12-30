// Replays the reference files (tests/data/*.tsv) and spec/config_cases.tsv against the built wasm file.
// Usage: node tools/wasm_replay.mjs <wasm file> <bits file> <repository root>
// The bits file comes from `cargo run -p ricemath-blackhole-wasm --example dump_bits`: it holds the bits of the
// Rust calls. A call of the wasm file must give the same bits. The script also checks the memory rules.
import fs from "node:fs";
import assert from "node:assert/strict";

const [wasmPath, bitsPath, root] = process.argv.slice(2);
const mod = new WebAssembly.Module(fs.readFileSync(wasmPath));
const inst = new WebAssembly.Instance(mod, {});
const x = inst.exports;
const mem = () => new DataView(x.memory.buffer);
const KINDS = ["UnknownKey", "UnknownSet", "BadNumber", "OutOfRange", "NegativeStdDev", "BadSyntax",
  "TooDeep", "DuplicateKey", "DuplicateSection", "NotSupported"];
let checked = 0;

const num = (t) => (t === "inf" ? Infinity : t === "-inf" ? -Infinity : t === "nan" ? NaN : parseFloat(t));
const hex = (v) => {
  const d = new DataView(new ArrayBuffer(8));
  d.setFloat64(0, v, true);
  return d.getBigUint64(0, true).toString(16).padStart(16, "0");
};
const alloc = (n) => {
  const p = x.rmw_alloc(n);
  assert.notEqual(p, 0, "rmw_alloc");
  return p;
};
const f64s = (vals) => {
  const p = alloc(8 * Math.max(vals.length, 1));
  vals.forEach((v, i) => mem().setFloat64(p + 8 * i, v, true));
  return p;
};
const readF = (p, i = 0) => mem().getFloat64(p + 8 * i, true);
const textBlock = (s) => {
  const b = Buffer.from(s, "utf8");
  const p = alloc(Math.max(b.length, 1));
  new Uint8Array(x.memory.buffer, p, b.length).set(b);
  return [p, b.length];
};

// One call that writes one double: returns "E<status>" or the bits.
function callOut(fn, args) {
  const out = alloc(8);
  const st = fn(...args, out);
  const r = st === 0 ? hex(readF(out)) : `E${st}`;
  assert.equal(x.rmw_free(out, 8), 0);
  return r;
}

const rust = fs.readFileSync(bitsPath, "utf8").split("\n").filter(Boolean).map((l) => l.split("\t"));
const handle = x.rmw_settings_new();

for (const row of rust) {
  if (row[0] !== "plain" && row[0] !== "u") continue;
  const [kind, stem, fname, ...rest] = row;
  const want = rest.pop();
  const ins = rest.filter((t) => t !== "").map(num);
  if (kind === "plain") {
    let name, args, withArgs;
    if (fname.includes(":")) {
      const [f, mode] = fname.split(":");
      const [kp, kl] = textBlock(mode);
      name = `rmw_remnant_${f}`;
      args = [kp, kl, ...ins];
      withArgs = [handle, kp, kl, ...ins];
    } else {
      name = `rmw_${stem}_${fname}`;
      args = ins;
      withArgs = [handle, ...ins];
    }
    assert.equal(typeof x[name], "function", `export ${name}`);
    assert.equal(callOut(x[name], args), want, `${name}(${ins})`);
    if (typeof x[`${name}_with`] === "function") {
      assert.equal(callOut(x[`${name}_with`], withArgs), want, `${name}_with(${ins})`);
    }
  } else {
    const name = `rmw_${stem}_${fname}_u`;
    assert.equal(typeof x[name], "function", `export ${name}`);
    const sd = ins.map((v) => Math.abs(v) * 0.01);
    const vp = f64s(ins), sp = f64s(sd), out = alloc(24);
    const st = x[name].length === 4 ? x[name](handle, vp, sp, out) : x[name](vp, sp, out);
    const got = st === 0 ? `${hex(readF(out, 0))} ${hex(readF(out, 1))}` : "E";
    assert.equal(got, want, `${name}(${ins})`);
  }
  checked += 1;
}

// spec/config_cases.tsv: the results of the wasm file have the bits of the Rust calls and the words of the file.
const cases = fs.readFileSync(`${root}/spec/config_cases.tsv`, "utf8").split("\n")
  .filter((l) => l && !l.startsWith("#")).map((l) => l.split("\t"));
const bitsByCase = new Map(rust.filter((r) => r[0] === "config").map((r) => [r[1], r]));
for (const [id, form, raw, expect, checks = ""] of cases) {
  const rr = bitsByCase.get(id);
  assert.ok(rr, `case ${id} in the bits file`);
  const text = raw.replaceAll("\\n", "\n").replaceAll("\\r", "\r").replaceAll("\\t", "\t");
  const h = x.rmw_settings_new();
  const [tp, tl] = textBlock(text);
  const applied = alloc(4), detail = alloc(12);
  const st = (form === "yaml" ? x.rmw_settings_apply_yaml : x.rmw_settings_apply_env_text)(h, tp, tl, applied, detail);
  const got = st === 0 ? `ok ${mem().getUint32(applied, true)}`
    : `error ${KINDS[st - 30]} ${mem().getUint32(detail, true)}`;
  assert.equal(got, expect, `${id}: result in the case file`);
  assert.equal(got, rr[2], `${id}: result of the Rust call`);
  const fp = alloc(8);
  assert.equal(x.rmw_settings_fingerprint(h, fp), 0);
  assert.equal(mem().getBigUint64(fp, true).toString(16).padStart(16, "0"), rr[3], `${id}: fingerprint`);
  let line = "";
  for (const pair of checks.split(";").filter(Boolean)) {
    const key = pair.split("=")[0];
    const [kp, kl] = textBlock(key);
    const out = alloc(16);
    assert.equal(x.rmw_settings_get(h, kp, kl, out), 0, `${id}: get ${key}`);
    line += `${key}=${hex(readF(out, 0))} ${hex(readF(out, 1))};`;
  }
  assert.equal(line, rr[4], `${id}: the settings have the bits of the Rust call`);
  assert.equal(x.rmw_settings_free(h), 0);
  checked += 1;
}

// Memory rules: wrong pointers and lengths give a status, never a trap.
{
  const p = alloc(16);
  assert.equal(x.rmw_free(p, 8), 3, "wrong length");
  assert.equal(x.rmw_free(p + 8, 8), 3, "pointer inside a block");
  assert.equal(x.rmw_free(p, 16), 0);
  assert.equal(x.rmw_free(p, 16), 3, "second free");
  assert.equal(x.rmw_free(0, 0), 3, "null block");
  assert.equal(x.rmw_alloc(0), 0);
  const small = alloc(8);
  assert.equal(x.rmw_kerr_isco_radius_rg(0.5, small + 4), 3, "out reaches past the block");
  assert.equal(x.rmw_kerr_isco_radius_rg(0.5, 0), 1, "null out");
  assert.equal(x.rmw_kerr_isco_radius_rg(0.5, 4294967000), 3, "out outside memory");
  assert.equal(x.rmw_kerr_isco_radius_rg(2, small), 10, "out of range");
  assert.equal(readF(small), 0, "output unchanged after an error");
  const bad = alloc(2);
  new Uint8Array(x.memory.buffer, bad, 2).set([0xff, 0xfe]);
  assert.equal(x.rmw_settings_get(handle, bad, 2, alloc(16)), 3, "text that is not UTF-8");
  assert.equal(x.rmw_settings_get(9999, bad, 2, small), 3, "wrong handle");
  assert.equal(x.rmw_settings_free(9999), 3);
  // batch: each element has the bits of the plain call; lengths are checked
  const spins = [0, 0.5, 0.9];
  const sp = f64s(spins), out = alloc(24);
  assert.equal(x.rmw_batch_isco_radius_rg(sp, 3, out, 3, 0), 0);
  spins.forEach((s, i) => assert.equal(hex(readF(out, i)), callOut(x.rmw_kerr_isco_radius_rg, [s]), "batch element"));
  assert.equal(x.rmw_batch_isco_radius_rg(sp, 4, out, 4, 0), 3, "length past the input block");
  assert.equal(x.rmw_batch_isco_radius_rg(sp, 3, out, 2, 0), 4, "result buffer too short");
  // text out: a buffer that is too small gives status 4 and the needed size
  const needed = alloc(8), buf = alloc(8);
  assert.equal(x.rmw_settings_yaml(handle, buf, 8, needed), 4);
  const n = Number(mem().getBigUint64(needed, true));
  const big = alloc(n);
  assert.equal(x.rmw_settings_yaml(handle, big, n, needed), 0);
  assert.ok(Buffer.from(x.memory.buffer, big, n).toString("utf8").startsWith("blackhole:"));
}
console.log(`wasm replay: ${checked} rows and cases have the bits of the Rust calls`);
