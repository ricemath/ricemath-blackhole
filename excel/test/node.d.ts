// The parts of Node that the tests use (no @types/node is needed).
declare module "node:fs" {
  export function readFileSync(path: string | URL, encoding?: string): any;
  export function mkdtempSync(prefix: string): string;
  export function cpSync(from: string, to: string, options?: { recursive?: boolean }): void;
  export function writeFileSync(path: string, data: string): void;
  export function existsSync(path: string): boolean;
  export function readdirSync(path: string): string[];
}
declare module "node:os" { export function tmpdir(): string; }
declare module "node:path" {
  export function join(...p: string[]): string;
  export function dirname(p: string): string;
  export function resolve(...p: string[]): string;
}
declare module "node:url" { export function fileURLToPath(u: string | URL): string; export function pathToFileURL(p: string): URL; }
declare module "node:assert/strict" {
  const assert: {
    (v: unknown, m?: string): asserts v;
    ok(v: unknown, m?: string): asserts v;
    equal(a: unknown, b: unknown, m?: string): void;
    match(a: string, r: RegExp, m?: string): void;
    throws(f: () => void, e?: RegExp | object, m?: string): void;
    rejects(f: () => Promise<unknown>, e?: RegExp | object, m?: string): Promise<void>;
    deepEqual(a: unknown, b: unknown, m?: string): void;
  };
  export default assert;
}
declare const process: { execPath: string; argv: string[]; exit(code?: number): never; env: Record<string, string | undefined> };
declare module "node:child_process" {
  export function spawnSync(cmd: string, args: string[], o?: { encoding?: string }): { status: number | null; stdout: string; stderr: string };
}
