// @ricemath/blackhole: JavaScript package over the wasm build (wasm/src/lib.rs).
// load() reads the bundled wasm file; init(bytes) also accepts caller-provided bytes.
import { FUNCTIONS } from "./functions.js";

let X = null;
let DEFAULT_HANDLE = 0;
const enc = new TextEncoder();
const dec = new TextDecoder();

const KINDS = {
  1: ["NullPointer", "a pointer is null"],
  2: ["Internal", "internal error of the library"],
  3: ["BadArgument", "a pointer, length or handle is wrong"],
  4: ["BufferTooSmall", "the buffer is too small"],
  10: ["OutOfRange", "is outside its range"],
  11: ["NotFinite", "the result is not finite"],
  20: ["BadStdDev", "the standard deviation is negative or not finite"],
  21: ["BadCorrelation", "the correlation matrix is not valid"],
  22: ["Unavailable", "the result is not available"],
};
const CONFIG_KINDS = ["UnknownKey", "UnknownSet", "BadNumber", "OutOfRange", "NegativeStdDev", "BadSyntax",
  "TooDeep", "DuplicateKey", "DuplicateSection", "NotSupported"];

export class BlackholeError extends Error {
  constructor(kind, reason, argument = null) {
    super(argument ? `${kind}: ${reason} (${argument})` : `${kind}: ${reason}`);
    this.name = "BlackholeError";
    this.kind = kind;
    this.argument = argument;
    this.reason = reason;
  }
}

export class ConfigError extends BlackholeError {
  constructor(kind, reason, detail = [0, 0, 0]) {
    super(kind, reason);
    this.name = "ConfigError";
    [this.line, this.start, this.end] = detail;
  }
}

function ready() {
  if (X === null) throw new BlackholeError("Internal", "call `await load()` or `await init(wasmBytes)` first");
  return X;
}

export async function init(source) {
  let src = await source;
  if (src === undefined) {
    const url = new URL("./blackhole.wasm", import.meta.url);
    if (url.protocol === "file:" && globalThis.process?.versions?.node) {
      const { readFile } = await import("node:fs/promises");
      src = await readFile(url);
    } else {
      src = await fetch(url);
      if (!src.ok) throw new Error(`Cannot load WebAssembly: HTTP ${src.status}`);
    }
  }
  let r;
  if (typeof Response !== "undefined" && src instanceof Response) {
    r = await WebAssembly.instantiate(await src.arrayBuffer(), {});
  } else {
    r = await WebAssembly.instantiate(src, {});
  }
  X = r.instance ?? r;
  X = X.exports;
  DEFAULT_HANDLE = X.rmw_settings_new();
}

export { init as load };

/** The size of the wasm memory in bytes (the tests use it to see that calls give their memory back). */
export function memoryBytes() {
  return ready().memory.buffer.byteLength;
}

// Memory: every block of one call goes back when the call ends, also after an error.
function scope(body) {
  const x = ready();
  const blocks = [];
  const alloc = (n) => {
    const len = Math.max(n, 8);
    const p = x.rmw_alloc(len);
    if (p === 0) throw new BlackholeError("Internal", "out of memory");
    blocks.push([p, len]);
    return p;
  };
  try {
    return body(alloc);
  } finally {
    for (const [p, len] of blocks) x.rmw_free(p, len);
  }
}

const view = () => new DataView(ready().memory.buffer);
const putF64s = (alloc, vals) => {
  const p = alloc(8 * vals.length);
  vals.forEach((v, i) => view().setFloat64(p + 8 * i, v, true));
  return p;
};
const putText = (alloc, s) => {
  const b = enc.encode(s);
  const p = alloc(b.length);
  new Uint8Array(ready().memory.buffer, p, b.length).set(b);
  return [p, b.length];
};

function lastArgument(alloc) {
  const buf = alloc(64), needed = alloc(8);
  const st = X.rmw_last_error_argument(buf, 64, needed);
  const n = Number(view().getBigUint64(needed, true));
  if (st !== 0 || n === 0) return null;
  return dec.decode(new Uint8Array(X.memory.buffer, buf, n));
}

function fail(status, alloc, names = [], values = []) {
  if (status >= 30 && status <= 39) {
    const kind = CONFIG_KINDS[status - 30];
    throw new ConfigError(kind, `config error: ${kind}`);
  }
  const [kind, text] = KINDS[status] ?? ["Internal", `status ${status}`];
  let argument = null;
  if (status === 10 || status === 11) {
    argument = lastArgument(alloc);
    const bad = values.findIndex((v) => !Number.isFinite(v));
    if (argument === null && bad >= 0) argument = names[bad];
    throw new BlackholeError(kind, argument ? `argument \`${argument}\` ${status === 10 ? text : "gives a result that is not finite"}` : text, argument);
  }
  throw new BlackholeError(kind, text, argument);
}

function configFail(status, alloc, detail) {
  if (status >= 30 && status <= 39) {
    const d = view();
    const kind = CONFIG_KINDS[status - 30];
    throw new ConfigError(kind, `config error: ${kind}`, [d.getUint32(detail, true), d.getUint32(detail + 4, true), d.getUint32(detail + 8, true)]);
  }
  return fail(status, alloc);
}

// ---- Settings ----
const HANDLES = new WeakMap();
const registry = new FinalizationRegistry((h) => { if (X) X.rmw_settings_free(h); });
const handleOf = (s) => {
  const h = HANDLES.get(s);
  if (h === undefined || h === 0) throw new BlackholeError("BadArgument", "settings were freed", "settings");
  return h;
};

export class Settings {
  constructor() {
    const h = ready().rmw_settings_new();
    if (h === 0) throw new BlackholeError("Internal", "out of memory");
    HANDLES.set(this, h);
    registry.register(this, h, this);
  }
  static fromYaml(text) { return new Settings().#also((s) => s.applyYaml(text)); }
  static fromEnvText(text) { return new Settings().#also((s) => s.applyEnvText(text)); }
  #also(f) { try { f(this); } catch (e) { this.free(); throw e; } return this; }
  #config(body) {
    const h = handleOf(this);
    return scope((alloc) => body(h, alloc, alloc(12)));
  }
  get(key) {
    return this.#config((h, alloc, detail) => {
      const [kp, kl] = putText(alloc, key), out = alloc(16);
      const st = X.rmw_settings_get(h, kp, kl, out);
      if (st !== 0) configFail(st, alloc, detail);
      return { value: view().getFloat64(out, true), stdDev: view().getFloat64(out + 8, true) };
    });
  }
  set(key, value, stdDev = 0) {
    this.#config((h, alloc, detail) => {
      const [kp, kl] = putText(alloc, key);
      const st = X.rmw_settings_set(h, kp, kl, value, stdDev, detail);
      if (st !== 0) configFail(st, alloc, detail);
    });
    return this;
  }
  setFraction(key, num, den) {
    this.#config((h, alloc, detail) => {
      const [kp, kl] = putText(alloc, key);
      const st = X.rmw_settings_set_fraction(h, kp, kl, BigInt(num), BigInt(den), detail);
      if (st !== 0) configFail(st, alloc, detail);
    });
    return this;
  }
  setNamed(key, setKey) {
    this.#config((h, alloc, detail) => {
      const [kp, kl] = putText(alloc, key), [sp, sl] = putText(alloc, setKey);
      const st = X.rmw_settings_set_named(h, kp, kl, sp, sl, detail);
      if (st !== 0) configFail(st, alloc, detail);
    });
    return this;
  }
  #apply(name, text) {
    return this.#config((h, alloc, detail) => {
      const [tp, tl] = putText(alloc, text), n = alloc(4);
      const st = X[name](h, tp, tl, n, detail);
      if (st !== 0) configFail(st, alloc, detail);
      return view().getUint32(n, true);
    });
  }
  applyYaml(text) { return this.#apply("rmw_settings_apply_yaml", text); }
  applyEnvText(text) { return this.#apply("rmw_settings_apply_env_text", text); }
  applyEnvVar(name, value) {
    return this.#config((h, alloc, detail) => {
      const [np, nl] = putText(alloc, name), [vp, vl] = putText(alloc, value), used = alloc(4);
      const st = X.rmw_settings_apply_env_var(h, np, nl, vp, vl, used, detail);
      if (st !== 0) configFail(st, alloc, detail);
      return view().getUint32(used, true) === 1;
    });
  }
  yaml() {
    return this.#config((h, alloc) => {
      const needed = alloc(8);
      let cap = 4096;
      for (;;) {
        const buf = alloc(cap);
        const st = X.rmw_settings_yaml(h, buf, cap, needed);
        const n = Number(view().getBigUint64(needed, true));
        if (st === 4) { cap = n; continue; }
        if (st !== 0) fail(st, alloc);
        return dec.decode(new Uint8Array(X.memory.buffer, buf, n));
      }
    });
  }
  fingerprint() {
    return this.#config((h, alloc) => {
      const out = alloc(8);
      const st = X.rmw_settings_fingerprint(h, out);
      if (st !== 0) fail(st, alloc);
      return view().getBigUint64(out, true);
    });
  }
  validate() {
    this.#config((h, alloc, detail) => {
      const st = X.rmw_settings_validate(h, detail);
      if (st !== 0) configFail(st, alloc, detail);
    });
  }
  reset() {
    const st = ready().rmw_settings_reset(handleOf(this));
    if (st !== 0) scope((alloc) => fail(st, alloc));
    return this;
  }
  free() {
    const h = HANDLES.get(this);
    if (h) {
      registry.unregister(this);
      HANDLES.set(this, 0);
      X.rmw_settings_free(h);
    }
  }
}

// ---- the calls of the modules ----
const isMeasure = (v) => v !== null && typeof v === "object" && "value" in v;
const isNamedForm = (a) => a !== null && typeof a === "object" && !Array.isArray(a) && !isMeasure(a);

// Reads the call: positional values or one object with the Rust argument names, then the options.
function readCall(path, spec, args, form = null) {
  const names = spec.args;
  let lead = null, raw, options;
  if (isNamedForm(args[0]) && !(form === "ratio" && ("num" in args[0] || "den" in args[0]))) {
    const obj = args[0];
    const known = new Set(spec.text ? [spec.text, ...names] : names);
    for (const k of Object.keys(obj)) {
      if (!known.has(k)) throw new BlackholeError("BadArgument", `${path}: unknown argument`, k);
    }
    if (spec.text) lead = obj[spec.text];
    raw = names.map((n) => obj[n]);
    options = args[1];
  } else {
    const skip = spec.text ? 1 : 0;
    if (spec.text) lead = args[0];
    raw = names.map((_, i) => args[skip + i]);
    options = args[skip + names.length];
  }
  if (spec.text && typeof lead !== "string") throw new BlackholeError("BadArgument", `${path}: a text is needed`, spec.text);
  const values = [], stdDevs = [];
  let uncertain = false;
  raw.forEach((v, i) => {
    if (form === "ratio" || form === "i64") {
      values.push(ratioValue(v, names[i], spec.forms.ratio === "exact", form === "i64"));
      stdDevs.push(0);
      return;
    }
    if (form === "f32") {
      if (typeof v !== "number") throw new BlackholeError("BadArgument", "a number is needed", names[i]);
      const rounded = Math.fround(v);
      if (!Number.isFinite(rounded)) throw new BlackholeError("NotFinite", "input does not fit f32", names[i]);
      values.push(rounded);
      stdDevs.push(0);
      return;
    }
    if (isMeasure(v)) {
      uncertain = true;
      values.push(v.value);
      stdDevs.push(v.stdDev ?? 0);
    } else {
      values.push(v);
      stdDevs.push(0);
    }
    if (typeof values[i] !== "number") throw new BlackholeError("BadArgument", `${path}: a number is needed`, names[i]);
    if (typeof stdDevs[i] !== "number" || stdDevs[i] < 0 || Number.isNaN(stdDevs[i])) {
      throw new BlackholeError("BadStdDev", "the standard deviation is negative or not finite", names[i]);
    }
  });
  if (uncertain && spec.u === null) {
    throw new BlackholeError("Unavailable", `${path} has no form with uncertainty`);
  }
  const settings = options?.settings;
  if (settings !== undefined && !(settings instanceof Settings)) {
    throw new BlackholeError("BadArgument", "settings must be a Settings object", "settings");
  }
  return { lead, values, stdDevs, uncertain, settings, correlation: options?.correlation };
}

function ratioValue(value, argument, exact, integerOnly) {
  const pair = typeof value === "bigint" ? { num: value, den: 1n } : value;
  if ((integerOnly && typeof value !== "bigint") || pair === null || typeof pair !== "object" ||
      typeof pair.num !== "bigint" || typeof pair.den !== "bigint") {
    throw new BlackholeError("BadArgument", "a bigint or a ratio with bigint parts is needed", argument);
  }
  const { num, den } = pair;
  if (num < -(1n << 63n) || num >= (1n << 63n) || den < -(1n << 63n) || den >= (1n << 63n) || den === 0n) {
    throw new BlackholeError("OutOfRange", "ratio parts must fit signed 64 bits and the denominator must be nonzero", argument);
  }
  if (!exact && num % den === 0n && BigInt(Number(num / den)) !== num / den) {
    throw new BlackholeError("OutOfRange", "integer cannot be represented exactly as a number", argument);
  }
  return [num, den];
}

function callForm(mod, path, spec, args, form) {
  const { lead, values, settings } = readCall(path, spec, args, form);
  return scope((alloc) => {
    const head = [];
    if (settings && spec.with) head.push(handleOf(settings));
    if (spec.text) head.push(...putText(alloc, lead));
    const exact = form !== "f32" && spec.forms.ratio === "exact";
    const out = alloc(exact ? 32 : 8);
    const inputs = form === "i64" ? values.map((v) => v[0]) : values.flat();
    const base = `rmw_${mod}_${spec.rust}${settings && spec.with ? "_with" : ""}_${form}`;
    const status = X[base](...head, ...inputs, out);
    if (status !== 0) fail(status, alloc, spec.args);
    const d = view();
    if (exact) {
      const integer128 = (p) => d.getBigUint64(p, true) + (d.getBigInt64(p + 8, true) << 64n);
      return { num: integer128(out), den: integer128(out + 16) };
    }
    const value = d.getFloat64(out, true);
    return form === "f32" ? Math.fround(value) : value;
  });
}

const WARNINGS = [null, "nearLimit", "outsideCalibration"];

function call(mod, path, spec, args) {
  const { lead, values, stdDevs, uncertain, settings, correlation } = readCall(path, spec, args);
  const base = `rmw_${mod}_${spec.rust}`;
  return scope((alloc) => {
    if (uncertain && correlation !== undefined) {
      // `_propagate` form: correlated inputs; the matrix is n by n, row by row.
      const n = values.length;
      const flat = correlation.flat();
      if (flat.length !== n * n || flat.some((c) => typeof c !== "number")) {
        throw new BlackholeError("BadCorrelation", "the correlation matrix is not valid", "correlation");
      }
      const vp = putF64s(alloc, values), sp = putF64s(alloc, stdDevs), cp = putF64s(alloc, flat);
      const gp = alloc(8 * n), out = alloc(24);
      const st = spec.u === "settings"
        ? X[`${base}_propagate`](settings ? handleOf(settings) : DEFAULT_HANDLE, vp, sp, cp, gp, out)
        : X[`${base}_propagate`](vp, sp, cp, gp, out);
      if (st !== 0) fail(st, alloc, spec.args, values);
      const d = view();
      return { value: d.getFloat64(out, true), stdDev: d.getFloat64(out + 8, true), warning: WARNINGS[d.getFloat64(out + 16, true)] ?? null };
    }
    if (uncertain) {
      const vp = putF64s(alloc, values), sp = putF64s(alloc, stdDevs), out = alloc(24);
      const st = spec.u === "settings"
        ? X[`${base}_u`](settings ? handleOf(settings) : DEFAULT_HANDLE, vp, sp, out)
        : X[`${base}_u`](vp, sp, out);
      if (st !== 0) fail(st, alloc, spec.args, values);
      const d = view();
      return { value: d.getFloat64(out, true), stdDev: d.getFloat64(out + 8, true), warning: WARNINGS[d.getFloat64(out + 16, true)] ?? null };
    }
    const head = [];
    if (settings && spec.with) head.push(handleOf(settings));
    if (spec.text) head.push(...putText(alloc, lead));
    const out = alloc(8);
    const st = X[settings && spec.with ? `${base}_with` : base](...head, ...values, out);
    if (st !== 0) fail(st, alloc, spec.args, values);
    return view().getFloat64(out, true);
  });
}

function makeModule(mod) {
  const o = {};
  for (const [js, spec] of Object.entries(FUNCTIONS[mod])) {
    o[js] = (...args) => call(mod, `${mod}.${js}`, spec, args);
    for (const form of Object.keys(spec.forms)) {
      const name = js + { f32: "F32", ratio: "Ratio", i64: "I64" }[form];
      o[name] = (...args) => callForm(mod, `${mod}.${name}`, spec, args, form);
    }
  }
  return Object.freeze(o);
}

const M = Object.fromEntries(Object.keys(FUNCTIONS).map((m) => [m, makeModule(m)]));
export const { accretion, binary, gw, kerr, orbit, remnant, subgrid, tde, winds } = M;
export { FUNCTIONS };
