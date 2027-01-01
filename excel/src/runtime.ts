// Runtime of the Excel (Office.js) functions: the calls go to the package of wasm/js/.
import * as bh from "../../wasm/js/index.js";
import { TABLE, VALUE_SETTINGS } from "../generated/table.ts";
import { ExcelError, type Entry } from "./types.ts";

export { ExcelError, TABLE };
export type { Entry };
export type Cell = unknown;
export type Excel = (...args: Cell[]) => Promise<unknown>;

type Loader = () => BufferSource | Response | Promise<BufferSource | Response>;
let loader: Loader | null = null;
let started: Promise<void> | null = null;
let defaultYaml = "";
const cache = new Map<string, bh.Settings>();

/** Tells the package where the wasm bytes are. The first call of a function loads them. */
export function useWasm(load: Loader): void {
  loader = load;
  started = null;
}

function ready(): Promise<void> {
  if (started === null) {
    if (loader === null) throw new ExcelError("#VALUE!", "call useWasm(...) before the first function", null);
    started = Promise.resolve(loader()).then((src) => bh.init(src as never));
  }
  return started;
}

type OfficeGlobal = { CustomFunctions?: {
  Error: new (code: string, message: string) => Error;
  ErrorCode: { invalidValue: string; invalidNumber: string };
  associate?: (id: string, fn: Excel) => void;
} };

/** Makes the error for the caller: a CustomFunctions.Error inside Office.js, an ExcelError otherwise. */
export function toExcelError(e: unknown, fallbackArgument: string | null = null): Error {
  if (e instanceof ExcelError) return e;
  const err = e as { kind?: string; argument?: string | null; message?: string };
  const num = err.kind === "OutOfRange" || err.kind === "NotFinite";
  const argument = err.argument ?? fallbackArgument;
  let message = err.message ?? String(e);
  if (argument && !message.includes(argument)) message += ` (argument ${argument})`;
  const cf = (globalThis as OfficeGlobal).CustomFunctions;
  if (cf) return new cf.Error(num ? cf.ErrorCode.invalidNumber : cf.ErrorCode.invalidValue, message);
  return new ExcelError(num ? "#NUM!" : "#VALUE!", message, argument);
}

// ---- settings: a settings argument is YAML text ----
function settingsFor(text: Cell): bh.Settings | undefined {
  const user = text === undefined || text === null || text === "" ? "" : text;
  if (typeof user !== "string") throw new ExcelError("#VALUE!", "settings must be YAML text (argument settings)", "settings");
  if (user === "" && defaultYaml === "") return undefined;
  const key = `${defaultYaml}\u0000${user}`;
  let s = cache.get(key);
  if (!s) {
    s = build(defaultYaml, user);
    if (cache.size >= 32) {
      const [oldest] = cache.keys();
      cache.get(oldest)?.free();
      cache.delete(oldest);
    }
    cache.set(key, s);
  }
  return s;
}

function build(...texts: string[]): bh.Settings {
  const s = new bh.Settings();
  try {
    for (const t of texts) if (t !== "") s.applyYaml(t);
  } catch (e) {
    s.free();
    throw e;
  }
  return s;
}

const withSettings = <T>(text: Cell, body: (s: bh.Settings) => T): T => {
  const s = settingsFor(text) ?? settingsFor("") ?? build("");
  try {
    return body(s);
  } finally {
    if (![...cache.values()].includes(s)) s.free();
  }
};

/** Settings functions. Each gives YAML text, or a table for DESCRIBE_SETTINGS. */
export const SETTINGS_FUNCTIONS: Record<string, Excel> = {
  SETTINGS_DEFAULT: async () => { await ready(); return editSettings(undefined, (s) => s.reset()); },
  SETTINGS_APPLY_YAML: async (text, settings) => {
    await ready();
    return editSettings(settings, (s) => s.applyYaml(textCell(text, "text")));
  },
  SETTINGS_GET: async (key, settings) => {
    await ready();
    return guard("key", () => withSettings(settings, (s) => {
      const value = s.get(textCell(key, "key"));
      return [[value.value, value.stdDev]];
    }));
  },
  SETTINGS_SET: async (key, value, stdDev, settings) => {
    await ready();
    return editSettings(settings, (s) => s.set(textCell(key, "key"), numberCell(value, "value"),
      stdDev === undefined || stdDev === null || stdDev === "" ? 0 : numberCell(stdDev, "std_dev")));
  },
  SETTINGS_SET_FRACTION: async (key, numerator, denominator, settings) => {
    await ready();
    return editSettings(settings, (s) => s.setFraction(textCell(key, "key"),
      integerCell(numerator, "numerator"), integerCell(denominator, "denominator")));
  },
  SETTINGS_SET_NAMED: async (key, setKey, settings) => {
    await ready();
    return editSettings(settings, (s) => s.setNamed(textCell(key, "key"), textCell(setKey, "set_key")));
  },
  SETTINGS_FINGERPRINT: async (settings) => {
    await ready();
    return guard("settings", () => withSettings(settings, (s) => s.fingerprint().toString()));
  },
  SETTINGS_VALIDATE: async (settings) => {
    await ready();
    return guard("settings", () => withSettings(settings, (s) => { s.validate(); return true; }));
  },
  SETTINGS: async () => { await ready(); return guard("settings", () => withSettings(undefined, settingsYaml)); },
  SETTINGS_FROM_YAML: async (text) => { await ready(); return fromText("applyYaml", text); },
  SETTINGS_FROM_ENV: async (text) => { await ready(); return fromText("applyEnvText", text); },
  SETTINGS_SET_DEFAULT: async (text) => {
    await ready();
    const yaml = fromText("applyYaml", text);
    defaultYaml = typeof text === "string" ? text : "";
    return yaml;
  },
  SETTINGS_YAML: async (settings) => { await ready(); return guard("settings", () => withSettings(settings, (s) => settingsYaml(s))); },
  DESCRIBE_SETTINGS: async (settings) => {
    await ready();
    return guard("settings", () => withSettings(settings, (s) => describe(s)));
  },
};

// The backend writer emits named sets. Preserve its flat numeric fields as worksheet text too.
function settingsYaml(s: bh.Settings): string {
  const flat = VALUE_SETTINGS.flatMap((key) => {
    const value = s.get(key);
    return [`  ${key}: ${value.value}\n`, `  ${key}_sd: ${value.stdDev}\n`];
  }).join("");
  return s.yaml() + flat;
}

function textCell(value: Cell, argument: string): string {
  if (typeof value !== "string") throw new ExcelError("#VALUE!", `text is needed (argument ${argument})`, argument);
  return value;
}

function numberCell(value: Cell, argument: string): number {
  if (typeof value !== "number" || !Number.isFinite(value)) {
    throw new ExcelError("#VALUE!", `a finite number is needed (argument ${argument})`, argument);
  }
  return value;
}

function integerCell(value: Cell, argument: string): number {
  const number = numberCell(value, argument);
  if (!Number.isSafeInteger(number)) throw new ExcelError("#VALUE!", `an exact integer is needed (argument ${argument})`, argument);
  return number;
}

// Mutate a fresh copy so failed edits and successful edits both leave cached settings intact.
function editSettings(text: Cell, edit: (s: bh.Settings) => unknown): string {
  return guard("settings", () => withSettings(text, (source) => {
    const copy = build(settingsYaml(source));
    try {
      edit(copy);
      return settingsYaml(copy);
    } finally {
      copy.free();
    }
  }));
}

function fromText(method: "applyYaml" | "applyEnvText", text: Cell): string {
  return guard("text", () => {
    if (typeof text !== "string") throw new ExcelError("#VALUE!", "text is needed (argument text)", "text");
    const s = new bh.Settings();
    try {
      s[method](text);
      return settingsYaml(s);
    } finally {
      s.free();
    }
  });
}

function guard<T>(argument: string, body: () => T): T {
  try {
    return body();
  } catch (e) {
    throw toExcelError(e, argument);
  }
}

/** The table key, value, std_dev: the keys are those of the YAML text of the settings. */
export function describe(s: bh.Settings): unknown[][] {
  const rows: unknown[][] = [["key", "value", "std_dev"]];
  for (const key of [...yamlKeys(s.yaml()), ...VALUE_SETTINGS]) {
    const g = s.get(key);
    rows.push([key, g.value, g.stdDev]);
  }
  return rows;
}

/** Dotted keys of the YAML text that Settings.yaml() writes: `section.key` for each line `    key: value`. */
export function yamlKeys(yaml: string): string[] {
  const keys: string[] = [];
  let section = "";
  for (const line of yaml.split("\n")) {
    const m = /^( *)([A-Za-z0-9_.]+):\s*([^#\s][^#]*)?(#.*)?$/.exec(line);
    if (!m) continue;
    const indent = m[1].length;
    if (indent === 2 && m[3] === undefined) section = m[2];
    else if (indent === 4 && section !== "" && m[3] !== undefined && m[2] !== "set" && !m[2].endsWith("_sd")) {
      keys.push(`${section}.${m[2]}`);
    }
  }
  return keys;
}

// ---- the functions of the table ----
type Mod = Record<string, Record<string, (...a: unknown[]) => unknown>>;
const isRange = (v: Cell): v is Cell[][] => Array.isArray(v);

function shapeOf(args: Cell[], names: string[]): [number, number] | null {
  let shape: [number, number] | null = null;
  args.forEach((a, i) => {
    if (!isRange(a)) return;
    const s: [number, number] = [a.length, a[0]?.length ?? 0];
    if (shape && (shape[0] !== s[0] || shape[1] !== s[1])) {
      throw new ExcelError("#VALUE!", `ranges have different sizes (argument ${names[i]})`, names[i]);
    }
    shape = s;
  });
  return shape;
}

function one(e: Entry, lead: Cell, values: Cell[], settings: Cell): number {
  const fn = (bh as unknown as Mod)[e.module][e.js];
  const opts = { settings: e.with ? settingsFor(settings) : undefined };
  return (e.text ? fn(lead, ...values, opts) : fn(...values, opts)) as number;
}

function plain(e: Entry): Excel {
  const names = e.text ? ["mode_key", ...e.args] : e.args;
  return async (...all) => {
    try {
      await ready();
      const settings = e.with ? all[names.length] : undefined;
      const shape = shapeOf(all.slice(0, names.length), names);
      const at = (a: Cell, r: number, c: number) => (isRange(a) ? a[r][c] : a);
      const call = (r: number, c: number) => {
        const cells = names.map((_, i) => at(all[i], r, c));
        return e.text ? one(e, cells[0], cells.slice(1), settings) : one(e, null, cells, settings);
      };
      if (!shape) return call(0, 0);
      return Array.from({ length: shape[0] }, (_, r) =>
        Array.from({ length: shape[1] }, (_, c) => { try { return call(r, c); } catch (x) { return toExcelError(x, null); } }));
    } catch (x) {
      throw toExcelError(x);
    }
  };
}

function uncertain(e: Entry): Excel {
  const n = e.args.length;
  return async (...all) => {
    try {
      await ready();
      const measures = e.args.map((_, i) => {
        if (isRange(all[i]) || isRange(all[n + i])) {
          throw new ExcelError("#VALUE!", `a single cell is needed (argument ${e.args[i]})`, e.args[i]);
        }
        return { value: all[i], stdDev: all[n + i] };
      });
      const corr = all[2 * n];
      const options: { settings?: bh.Settings; correlation?: number[][] } = { settings: settingsFor(all[2 * n + 1]) };
      if (corr !== undefined && corr !== null && corr !== "") {
        if (!isRange(corr)) throw new ExcelError("#VALUE!", "a range is needed (argument correlation)", "correlation");
        options.correlation = corr as number[][];
      }
      const fn = (bh as unknown as Mod)[e.module][e.js];
      const r = fn(...(measures as unknown[]), options) as { value: number; stdDev: number; warning: string | null };
      return [[r.value, r.stdDev, r.warning ?? ""]];
    } catch (x) {
      throw toExcelError(x);
    }
  };
}

/** All functions: id -> function. A function ends with `_U` for the form with standard deviations. */
export function buildFunctions(table: Entry[] = TABLE): Record<string, Excel> {
  const out: Record<string, Excel> = { ...SETTINGS_FUNCTIONS };
  for (const e of table) {
    out[e.id] = plain(e);
    if (e.u !== null) out[`${e.id}_U`] = uncertain(e);
  }
  return out;
}

export const FUNCTIONS = buildFunctions();

/** Binds the functions to Office.js: call it once in the page of the functions. */
export function register(): void {
  const cf = (globalThis as OfficeGlobal).CustomFunctions;
  if (!cf?.associate) throw new ExcelError("#VALUE!", "Office.js CustomFunctions is not present", null);
  for (const [id, fn] of Object.entries(FUNCTIONS)) cf.associate(id, fn);
}
