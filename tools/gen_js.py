"""Writes wasm/js/functions.js and wasm/js/index.d.ts from wasm/src/generated.rs.

`--check` fails when a file differs. The JavaScript names are the Rust names in camelCase; the argument
names are the Rust argument names.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "wasm/src/generated.rs"
OUT_FN = ROOT / "wasm/js/functions.js"
OUT_DTS = ROOT / "wasm/js/index.d.ts"

# The quasinormal modes take a mode key (text) first; they are written by hand in wasm/src/lib.rs.
REMNANT = [
    ("qnm_frequency_hz", ["mass_final_msun", "spin_final"], True),
    ("qnm_quality_factor", ["spin_final"], False),
]


def camel(s):
    head, *rest = s.split("_")
    return head + "".join(p.capitalize() for p in rest)


def parse():
    text = SRC.read_text()
    plain = {}
    for m in re.finditer(r"^plain_fn!\((\w+), ricemath_blackhole::(\w+)::(\w+), \(([^)]*)\)\);", text, re.MULTILINE):
        plain[(m[2], m[3])] = {"args": [a.strip() for a in m[4].split(",")], "with": False, "u": None}
    for m in re.finditer(r"^with_fn!\((\w+), ricemath_blackhole::(\w+)::(\w+)_with, \(([^)]*)\)\);", text, re.MULTILINE):
        plain[(m[2], m[3])]["with"] = True
    for m in re.finditer(r"^u_fn!\((\w+), (\d+), (\w+), (\w+)_u, (\w+), \(([^)]*)\)\);", text, re.MULTILINE):
        row = plain[(m[3], m[4])]
        assert len(row["args"]) == int(m[2]), m[0]
        assert (m[1] == "settings") == row["with"], m[0]
        row["u"] = m[1]
    for name, args, has_with in REMNANT:
        plain[("remnant", name)] = {"args": args, "with": has_with, "u": None, "text": "mode"}
    mods = {}
    for (mod, name), row in sorted(plain.items()):
        mods.setdefault(mod, {})[name] = row
    return mods


def functions_mjs(mods):
    out = ["// Written by tools/gen_js.py from wasm/src/generated.rs. Do not edit.",
           "// module -> JavaScript name -> {rust name, argument names, with: has a settings form,",
           "// u: null or the kind of the uncertain form, text: name of a leading text argument}.",
           "export const FUNCTIONS = {"]
    for mod, fns in mods.items():
        out.append(f"  {mod}: {{")
        for name, r in fns.items():
            args = ", ".join(f'"{a}"' for a in r["args"])
            u = "null" if r["u"] is None else f'"{r["u"]}"'
            text = f', text: "{r["text"]}"' if "text" in r else ""
            out.append(f'    {camel(name)}: {{ rust: "{name}", args: [{args}], with: {str(r["with"]).lower()}, u: {u}{text} }},')
        out.append("  },")
    out.append("};")
    return "\n".join(out) + "\n"


HEAD = """// Written by tools/gen_js.py from wasm/src/generated.rs. Do not edit.
/** A number with a standard deviation. `stdDev` is 0 when it is missing. */
export interface Measure {
  value: number;
  stdDev?: number;
}
/** A result with its standard deviation. `warning` is null when there is none. */
export interface Uncertain {
  value: number;
  stdDev: number;
  warning: "nearLimit" | "outsideCalibration" | null;
}
/** Options of a call: the settings that the call uses (the default settings when missing). */
export interface CallOptions {
  settings?: Settings;
  /** Correlation matrix of the inputs (n by n, rows); only for calls with a value that has an uncertainty. */
  correlation?: number[][];
}
export type ErrorKind =
  | "NullPointer" | "Internal" | "BadArgument" | "BufferTooSmall" | "OutOfRange" | "NotFinite"
  | "BadStdDev" | "BadCorrelation" | "Unavailable"
  | "UnknownKey" | "UnknownSet" | "BadNumber" | "NegativeStdDev" | "BadSyntax" | "TooDeep"
  | "DuplicateKey" | "DuplicateSection" | "NotSupported";
/** The error of each call. `argument` is the name of the Rust argument, or null when none applies. */
export class BlackholeError extends Error {
  readonly kind: ErrorKind;
  readonly argument: string | null;
  readonly reason: string;
  constructor(kind: ErrorKind, reason: string, argument?: string | null);
}
/** A config error of `Settings`: `line`, `start` and `end` are those of the config text (0 when none). */
export class ConfigError extends BlackholeError {
  readonly line: number;
  readonly start: number;
  readonly end: number;
}
/** Starts the module. The argument is the bytes of the wasm file, a `WebAssembly.Module` or a `Response`
 * (or a promise of one of them). With no argument, loads the bundled wasm file. */
export function init(source?: BufferSource | WebAssembly.Module | Response | Promise<BufferSource | WebAssembly.Module | Response>): Promise<void>;
/** Loads the bundled wasm file, or the bytes/module/response provided by the caller. */
export const load: typeof init;
/** The size of the wasm memory in bytes. */
export function memoryBytes(): number;
/** Settings: a handle in the wasm memory. Call `free()` when done (a collected object frees itself). */
export class Settings {
  constructor();
  static fromYaml(text: string): Settings;
  static fromEnvText(text: string): Settings;
  get(key: string): { value: number; stdDev: number };
  set(key: string, value: number, stdDev?: number): this;
  setFraction(key: string, num: number | bigint, den: number | bigint): this;
  setNamed(key: string, setKey: string): this;
  applyYaml(text: string): number;
  applyEnvText(text: string): number;
  applyEnvVar(name: string, value: string): boolean;
  yaml(): string;
  fingerprint(): bigint;
  validate(): void;
  reset(): this;
  free(): void;
}
"""


def dts(mods):
    out = [HEAD]
    for mod, fns in mods.items():
        out.append(f"export const {mod}: {{")
        for name, r in fns.items():
            js = camel(name)
            names = r["args"]
            lead = ["mode: string"] if "text" in r else []
            opt = ", options?: CallOptions" if r["with"] else ""
            nargs = ", ".join(lead + [f"{a}: number" for a in names])
            margs = ", ".join(lead + [f"{a}: number | Measure" for a in names])
            nobj = "; ".join(lead + [f"{a}: number" for a in names])
            mobj = "; ".join(lead + [f"{a}: number | Measure" for a in names])
            out.append(f"  {js}({nargs}{opt}): number;")
            if r["u"]:
                out.append(f"  {js}({margs}{opt}): Uncertain;")
            out.append(f"  {js}(args: {{ {nobj} }}{opt}): number;")
            if r["u"]:
                out.append(f"  {js}(args: {{ {mobj} }}{opt}): Uncertain;")
        out.append("};")
    return "\n".join(out) + "\n"


def main():
    mods = parse()
    files = {OUT_FN: functions_mjs(mods), OUT_DTS: dts(mods)}
    if "--check" in sys.argv:
        for path, text in files.items():
            if not path.exists() or path.read_text() != text:
                sys.exit(f"gen_js: {path.relative_to(ROOT)} differs; run tools/gen_js.py")
        print("gen_js: functions.js and index.d.ts are current")
        return
    OUT_FN.parent.mkdir(parents=True, exist_ok=True)
    for path, text in files.items():
        path.write_text(text)


main()
