// Tests of the Excel (Office.js) package. Usage: node excel/test/run.ts <wasm file> <repository root>
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { pathToFileURL } from "node:url";
import { FUNCTIONS, TABLE, ExcelError, useWasm } from "../src/index.ts";
import { coverageGaps, headerFunctions } from "./coverage.ts";

const [wasmPath, root] = process.argv.slice(2);
const excelDir = path.join(root, "excel");
useWasm(() => fs.readFileSync(wasmPath));
const call = (id: string, ...a: unknown[]) => (FUNCTIONS[id] as (...x: unknown[]) => Promise<any>)(...a);
const num = (t: string) => (t === "inf" ? Infinity : t === "-inf" ? -Infinity : t === "nan" ? NaN : parseFloat(t));
const close = (a: number, b: number, rel: number) => a === b || Math.abs(a - b) <= rel * Math.max(Math.abs(b), 1);

// 1. reference data, read in place
let rows = 0;
for (const file of fs.readdirSync(path.join(root, "tests", "data")).filter((f) => f.endsWith(".tsv")).sort()) {
  for (const line of fs.readFileSync(path.join(root, "tests", "data", file), "utf8").split("\n")) {
    const cells = line.split("\t");
    if (!cells[0] || cells[0] === "function") continue;
    const [short, mode] = cells[0].split(":");
    const e = TABLE.find((t) => t.id.endsWith(`_${short.toUpperCase()}`) && t.id === `${t.module}_${short}`.toUpperCase());
    if (!e) continue;
    const n = e.args.length;
    const inputs = cells.slice(1, n + 1).map(num);
    const want = num(cells.slice(n + 1).find((c: string) => c !== "") ?? "nan");
    let got: number;
    try {
      got = await call(e.id, ...(mode ? [mode] : []), ...inputs);
    } catch (x) {
      assert.ok(x instanceof ExcelError, "an error is an ExcelError");
      continue; // a row outside the range of the function
    }
    assert.ok(close(got, want, 1e-6), `${e.id}(${inputs}) = ${got}, reference ${want}`);
    rows += 1;
  }
}
assert.ok(rows > 100, `reference rows replayed: ${rows}`);
console.log(`excel tests: ${rows} reference rows agree`);

// 2. one invalid input for each function: the error has its kind and the argument name; the process goes on
for (const e of TABLE) {
  const args = e.args.map(() => 0.5);
  args[0] = "x" as unknown as number;
  const lead = e.text ? ["berti06_l2_m2_n0"] : [];
  await assert.rejects(() => call(e.id, ...lead, ...args), (err: ExcelError) => err instanceof ExcelError && err.code === "#VALUE!" && err.message.includes(e.args[0]));
  if (e.u) {
    const values = e.args.map(() => 0.5);
    await assert.rejects(() => call(`${e.id}_U`, ...values, ...e.args.map(() => -1)), (err: ExcelError) => err instanceof ExcelError && err.message.includes(e.args[0]));
  }
}
await assert.rejects(() => call("KERR_ISCO_RADIUS_RG", 2), (err: ExcelError) => err.code === "#NUM!" && err.message.includes("spin"));
assert.equal(await call("KERR_ISCO_RADIUS_RG", 0), 6, "the process goes on after an error");
console.log(`excel tests: invalid input rejected for ${TABLE.length} functions`);

// 3. ranges give arrays
const arr = await call("KERR_ISCO_RADIUS_RG", [[0, 0.5], [2, 0.9]]);
assert.equal(arr[0][0], 6);
assert.ok(arr[1][0] instanceof ExcelError && arr[1][0].code === "#NUM!", "an element error stays in the array");
assert.ok(close(arr[1][1], await call("KERR_ISCO_RADIUS_RG", 0.9), 1e-15));

// 4. uncertain forms
const plainV = await call("KERR_ISCO_RADIUS_RG", 0.5);
const u = await call("KERR_ISCO_RADIUS_RG_U", 0.5, 0.01);
assert.equal(u[0].length, 3);
assert.equal(u[0][0], plainV);
assert.ok(u[0][1] > 0, "std_dev is positive");
const uc = await call("KERR_ISCO_RADIUS_RG_U", 0.5, 0.01, [[1]]);
assert.ok(close(uc[0][1], u[0][1], 1e-12), "correlation 1 by 1");
await assert.rejects(() => call("KERR_ISCO_RADIUS_RG_U", 0.5, 0.01, [[1, 0], [0, 1]]), (err: ExcelError) => err.message.includes("correlation"));
await assert.rejects(() => call("KERR_ISCO_RADIUS_RG_U", 0.5, -1), (err: ExcelError) => err.message.includes("spin"));

// 5. settings: cases of spec/config_cases.tsv
const unescape = (s: string) => s.replaceAll("\\n", "\n").replaceAll("\\r", "\r").replaceAll("\\t", "\t");
let cases = 0;
for (const line of fs.readFileSync(path.join(root, "spec", "config_cases.tsv"), "utf8").split("\n")) {
  if (!line || line.startsWith("#")) continue;
  const [id, form, raw, expect, checks = ""] = line.split("\t");
  const fn = form === "yaml" ? "SETTINGS_FROM_YAML" : "SETTINGS_FROM_ENV";
  if (expect.startsWith("error")) {
    const kind = expect.split(" ")[1];
    await assert.rejects(() => call(fn, unescape(raw)), (err: ExcelError) => err.message.includes(kind), `${id}: ${kind}`);
  } else {
    const yaml: string = await call(fn, unescape(raw));
    const table: unknown[][] = await call("DESCRIBE_SETTINGS", yaml);
    for (const pair of checks.split(";").filter(Boolean)) {
      const [key, rest] = pair.split("=");
      const [value, sd] = rest.split(" ").map(Number);
      const row = table.find((r) => r[0] === key);
      assert.ok(row, `${id}: key ${key} in the table`);
      assert.ok(close(row[1] as number, value, 1e-15) && close(row[2] as number, sd, 1e-15), `${id}: ${key}`);
    }
  }
  cases += 1;
}
assert.ok(cases > 20, "config cases");
console.log(`excel tests: ${cases} config cases agree`);

// 6. settings in a call, the default, YAML and describe
const base = await call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6);
const custom = "blackhole:\n  constants.speed_of_light: 3e8\n";
assert.ok((await call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6, custom)) !== base, "settings argument changes the result");
assert.equal(await call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6), base);
await call("SETTINGS_SET_DEFAULT", custom);
assert.ok((await call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6)) !== base, "the default changes");
await call("SETTINGS_SET_DEFAULT", "");
assert.equal(await call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6), base, "the default is back");
assert.match(await call("SETTINGS_YAML"), /speed_of_light/);
assert.ok(((await call("DESCRIBE_SETTINGS")) as unknown[][]).length > 5, "describe");
await assert.rejects(() => call("ACCRETION_EDDINGTON_LUMINOSITY_ERG_S", 1e6, "blackhole:\n  constants.gravity: 1\n"), (err: ExcelError) => err.code === "#VALUE!");
console.log("excel tests: settings agree");

// 7. coverage of the C header
const header = fs.readFileSync(path.join(root, "capi", "include", "ricemath_blackhole.h"), "utf8");
assert.deepEqual(coverageGaps(header, excelDir), [], "each function of the header is in excel/");
assert.throws(() => headerFunctions("no function here"), /no function found/);
const copy = fs.mkdtempSync(path.join(os.tmpdir(), "excel-copy-"));
fs.cpSync(excelDir, copy, { recursive: true });
const jsonPath = path.join(copy, "generated", "functions.json");
const meta = JSON.parse(fs.readFileSync(jsonPath, "utf8"));
meta.functions = meta.functions.filter((f: { id: string }) => f.id !== "KERR_ISCO_RADIUS_RG");
fs.writeFileSync(jsonPath, JSON.stringify(meta));
const gaps = coverageGaps(header, copy);
assert.ok(gaps.some((g) => g.name === "kerr_isco_radius_rg"), "the coverage test names the missing function");
console.log(`excel tests: coverage of ${headerFunctions(header).size} header functions`);

// 8. the example of excel/README.md
const readme = fs.readFileSync(path.join(excelDir, "README.md"), "utf8");
assert.ok(readme.includes("<!-- user-page -->"), "user page mark");
const code = /```ts\n(import [\s\S]*?)```/.exec(readme);
const want = /Output:\n\n```text\n([\s\S]*?)```/.exec(readme);
assert.ok(code && want, "example and output block");
const dir = fs.mkdtempSync(path.join(os.tmpdir(), "excel-example-"));
const src = code[1]
  .replace('"./src/index.ts"', JSON.stringify(pathToFileURL(path.join(excelDir, "src", "index.ts")).href))
  .replace('"blackhole.wasm"', JSON.stringify(wasmPath));
const file = path.join(dir, "example.ts");
fs.writeFileSync(file, src);
const r = spawnSync(process.execPath, [file], { encoding: "utf8" });
assert.equal(r.status, 0, `example failed: ${r.stderr}`);
assert.equal(r.stdout, want[1], "output of the README example");
console.log("excel tests: README example output matches");
