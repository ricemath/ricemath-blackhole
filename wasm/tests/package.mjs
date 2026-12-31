// Given a built npm package, installing its archive elsewhere needs no build step.
import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import test from "node:test";

const root = fileURLToPath(new URL("../../", import.meta.url));
const pkgDir = path.join(root, "wasm/js");
const manifest = JSON.parse(readFileSync(path.join(pkgDir, "package.json"), "utf8"));

function run(command, args, cwd, env = process.env) {
  return execFileSync(command, args, { cwd, env, encoding: "utf8", timeout: 20000 });
}

test("Given an archive, when installed outside the repository, load() matches recorded Rust bits", { timeout: 55000 }, () => {
  const dir = mkdtempSync(path.join(tmpdir(), "blackhole-npm-"));
  try {
    const env = { ...process.env, npm_config_cache: path.join(dir, "cache"), npm_config_offline: "true" };
    assert.equal(manifest.name, "@ricemath/blackhole");
    const cargoVersion = /^version = "([^"]+)"/m.exec(readFileSync(path.join(root, "Cargo.toml"), "utf8"))[1];
    assert.equal(manifest.version, cargoVersion);
    assert.equal(Object.hasOwn(manifest, "private"), false);
    assert.equal(manifest.publishConfig.access, "public");
    assert.equal(manifest.repository.directory, "wasm/js");
    assert.equal(manifest.repository.url, "git+https://github.com/ricemath/ricemath-blackhole.git");
    assert.equal(manifest.engines.node, ">=22");
    const packed = JSON.parse(run("npm", ["pack", "--offline", "--json", "--pack-destination", dir], pkgDir, env));
    assert.equal(packed.length, 1);
    const archive = path.join(dir, packed[0].filename);
    const expectedFiles = [...manifest.files, "package.json"].sort();
    assert.ok(expectedFiles.includes("blackhole.wasm"));
    assert.deepEqual(packed[0].files.map((entry) => entry.path).sort(), expectedFiles);
    const entries = run("tar", ["-tzf", archive], dir).trim().split("\n");
    assert.deepEqual(entries.map((name) => name.replace(/^package\//, "")).sort(), expectedFiles);
    run("npm", ["install", "--offline", "--no-audit", "--no-fund", archive], dir, env);
    for (const name of ["LICENSE-MIT", "LICENSE-APACHE", "NOTICE"]) {
      assert.deepEqual(readFileSync(path.join(dir, "node_modules/@ricemath/blackhole", name)), readFileSync(path.join(root, name)));
    }
    const results = process.env.RICEMATH_BLACKHOLE_RESULTS;
    assert.ok(results, "RICEMATH_BLACKHOLE_RESULTS must name dump_bits output");
    const row = readFileSync(results, "utf8").trim().split("\n").map((line) => line.split("\t"))
      .find((cols) => cols[0] === "plain" && cols[1] === "accretion" && cols[2] === "eddington_luminosity_erg_s" && /^[0-9a-f]{16}$/.test(cols.at(-1)));
    assert.ok(row, "a successful recorded Eddington luminosity result is required");
    const script = `
      import assert from "node:assert/strict";
      import { readFile } from "node:fs/promises";
      import { load, init, accretion } from "@ricemath/blackhole";
      const [mass, expected] = JSON.parse(process.argv[2]);
      const bits = (value) => {
        const view = new DataView(new ArrayBuffer(8));
        view.setFloat64(0, value, true);
        return view.getBigUint64(0, true).toString(16).padStart(16, "0");
      };
      await load();
      assert.equal(bits(accretion.eddingtonLuminosityErgS(Number(mass))), expected);
      const bytes = await readFile(new URL(import.meta.resolve("@ricemath/blackhole/blackhole.wasm")));
      await init(bytes);
      assert.equal(bits(accretion.eddingtonLuminosityErgS(Number(mass))), expected);
      await load(Promise.resolve(new Response(bytes)));
      assert.equal(bits(accretion.eddingtonLuminosityErgS(Number(mass))), expected);
      await load(await WebAssembly.compile(bytes));
      assert.equal(bits(accretion.eddingtonLuminosityErgS(Number(mass))), expected);
      await assert.rejects(load(new Uint8Array()), WebAssembly.CompileError);
      console.log("installed load() and explicit inputs match recorded Rust bits");
    `;
    const runner = path.join(dir, "check.mjs");
    writeFileSync(runner, script);
    assert.match(run(process.execPath, [runner, JSON.stringify([row[3], row.at(-1)])], dir, env), /match recorded Rust bits/);

    // Run the documented no-argument example against the installed package as well.
    const readme = readFileSync(path.join(pkgDir, "README.md"), "utf8");
    const code = /```js\n(import \{ load,[\s\S]*?)```/.exec(readme);
    const output = /Output:\n\n```text\n([\s\S]*?)```/.exec(readme);
    assert.ok(code && output, "README example and output");
    writeFileSync(runner, code[1]);
    assert.equal(run(process.execPath, [runner], dir, env), output[1]);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Given a browser module, when load() runs, it fetches adjacent wasm and reports HTTP errors", { timeout: 20000 }, () => {
  const script = `
    import assert from "node:assert/strict";
    import { readFileSync } from "node:fs";
    import { SourceTextModule, createContext } from "node:vm";
    const base = new URL("https://example.invalid/index.js");
    const bytes = readFileSync("wasm/js/blackhole.wasm");
    let calls = 0;
    let status = 200;
    const context = createContext({
      URL, Response, WebAssembly, TextEncoder, TextDecoder,
      fetch: async (url) => {
        calls += 1;
        assert.equal(url.href, new URL("./blackhole.wasm", base).href);
        return new Response(bytes, { status });
      },
    });
    const functions = new SourceTextModule(readFileSync("wasm/js/functions.js", "utf8"), { context });
    const module = new SourceTextModule(readFileSync("wasm/js/index.js", "utf8"), {
      context,
      initializeImportMeta: (meta) => { meta.url = base.href; },
      importModuleDynamically: () => { throw new Error("browser must not import Node fs"); },
    });
    await module.link((name) => {
      assert.equal(name, "./functions.js");
      return functions;
    });
    await module.evaluate();
    await module.namespace.load();
    assert.equal(calls, 1);
    assert.ok(module.namespace.memoryBytes() > 0);
    status = 404;
    await assert.rejects(module.namespace.load(), /HTTP 404/);
    assert.equal(calls, 2);
  `;
  run(process.execPath, ["--experimental-vm-modules", "--input-type=module", "-e", script], root);
});
