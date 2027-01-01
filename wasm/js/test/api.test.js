// Typed tests of the package: `tsc --strict --checkJs` checks this file against index.d.ts, and
// run.mjs runs it with Node. The file reads nothing: run.mjs gives it the bytes of the wasm file.
import { init, memoryBytes, kerr, accretion, remnant, tde, Settings, BlackholeError, ConfigError } from "../index.js";

/** @param {boolean} cond @param {string} msg */
function ok(cond, msg) {
  if (!cond) throw new Error(`test failed: ${msg}`);
}
/** @param {unknown} a @param {unknown} b @param {string} msg */
function same(a, b, msg) {
  ok(Object.is(a, b), `${msg}: got ${String(a)}, want ${String(b)}`);
}
/** @param {() => unknown} f @returns {BlackholeError} */
function thrown(f) {
  try {
    f();
  } catch (e) {
    if (e instanceof BlackholeError) return e;
    throw e;
  }
  throw new Error("test failed: no error");
}

/** @param {BufferSource} wasm */
export async function run(wasm) {
  const early = thrown(() => kerr.iscoRadiusRg(0.5));
  same(early.kind, "Internal", "call before init");
  await init(wasm);

  // plain, named and settings forms give the same bits
  const a = kerr.iscoRadiusRg(0.5);
  same(kerr.iscoRadiusRg({ spin: 0.5 }), a, "named form");
  same(kerr.gravitationalRadius(10, { settings: new Settings() }), kerr.gravitationalRadius(10), "default settings handle");
  same(kerr.orbitalFrequencyHz({ mass_msun: 10, spin: 0.5, radius_rg: 6 }), kerr.orbitalFrequencyHz(10, 0.5, 6), "named, 3 arguments");

  // Number forms retain named calls, mixed integers/fractions, and the settings option.
  same(kerr.horizonRadiusRgF32({ spin: 0.5 }), Math.fround(kerr.horizonRadiusRg(Math.fround(0.5))), "f32 named call");
  same(kerr.horizonRadiusRgRatio({ num: 1n, den: 2n }), kerr.horizonRadiusRg(0.5), "ratio call");
  same(kerr.horizonRadiusRgRatio({ spin: { num: 1n, den: 2n } }), kerr.horizonRadiusRg(0.5), "ratio named call");
  same(kerr.gravitationalRadiusI64(10n), kerr.gravitationalRadius(10), "integer call");
  same(accretion.bondiRadiusRatio(10n, { num: 1n, den: 2n }), accretion.bondiRadius(10, 0.5), "mixed exact inputs");

  // uncertain
  const u = kerr.gravitationalRadius({ value: 10, stdDev: 0.5 });
  same(u.value, kerr.gravitationalRadius(10), "uncertain value is the plain value");
  ok(u.stdDev > 0, "stdDev above 0");
  same(u.warning, null, "no warning");
  const z = kerr.iscoRadiusRg({ value: 0.5 });
  same(z.stdDev, 0, "stdDev 0 when missing");
  const mixed = accretion.bondiRadius({ value: 10, stdDev: 1 }, 10);
  ok(mixed.stdDev > 0, "mixed plain and measured");

  // settings change the result
  const s = new Settings();
  const c0 = s.get("constants.speed_of_light");
  same(c0.stdDev, 0, "get stdDev");
  s.set("constants.speed_of_light", 3e8);
  same(s.get("constants.speed_of_light").value, 3e8, "set");
  ok(kerr.gravitationalRadius(10, { settings: s }) !== kerr.gravitationalRadius(10), "settings used");
  same(kerr.gravitationalRadiusRatio(10n, { settings: s }), kerr.gravitationalRadius(10, { settings: s }), "ratio uses custom settings");
  same(kerr.gravitationalRadiusI64(10n, { settings: s }), kerr.gravitationalRadius(10, { settings: s }), "integer uses custom settings");
  same(kerr.gravitationalRadiusF32(10, { settings: s }), Math.fround(kerr.gravitationalRadius(10, { settings: s })), "f32 uses custom settings");
  ok(s.yaml().includes("speed_of_light"), "yaml text");
  const fp = s.fingerprint();
  s.reset();
  ok(fp !== s.fingerprint(), "fingerprint changes with the values");
  same(s.fingerprint(), new Settings().fingerprint(), "reset gives the defaults");
  const y = Settings.fromYaml("blackhole:\n  constants.gravitational_constant: 6.7e-11\n");
  same(y.get("constants.gravitational_constant").value, 6.7e-11, "fromYaml");
  const e = Settings.fromEnvText("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3e8\n");
  same(e.get("constants.speed_of_light").value, 3e8, "fromEnvText");
  same(e.applyEnvVar("PATH", "/usr/bin"), false, "foreign variable");
  same(e.applyEnvVar("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", "2e8"), true, "own variable");
  e.setFraction("eddington_rate_efficiency", 1, 8);
  same(e.get("eddington_rate_efficiency").value, 0.125, "setFraction");
  e.setNamed("constants", "codata2022_iau2015");
  same(e.get("constants.speed_of_light").value, 299792458, "setNamed");
  e.validate();

  // quasinormal modes: text first
  const q = remnant.qnmQualityFactor("berti06_l2_m2_n0", 0.7);
  ok(q > 0, "quality factor");
  same(remnant.qnmFrequencyHz({ mode: "berti06_l2_m2_n0", mass_final_msun: 10, spin_final: 0 }, { settings: s }) > 0, true, "frequency with settings");
  same(thrown(() => remnant.qnmQualityFactor("nope", 0.7)).kind, "UnknownSet", "unknown mode");

  // errors: kind, argument, reason
  const r = thrown(() => kerr.iscoRadiusRg(2));
  same(r.kind, "OutOfRange", "kind");
  same(r.argument, "spin", "argument");
  ok(r.reason.includes("spin"), "reason names the argument");
  same(thrown(() => tde.tidalRadius(10, 1, Number.NaN)).argument, "star_radius_rsun", "non-finite argument");
  same(thrown(() => kerr.iscoRadiusRg({ value: 0.5, stdDev: -1 })).kind, "BadStdDev", "negative stdDev");
  same(thrown(() => kerr.gravitationalRadius(10, { settings: /** @type {any} */ ({}) })).kind, "BadArgument", "wrong settings");
  const unknown = thrown(() => kerr.iscoRadiusRg(/** @type {any} */ ({ spin: 0.5, extra: 1 })));
  same(unknown.argument, "extra", "unknown argument name");
  let cfg;
  try {
    Settings.fromYaml("blackhole:\n  no_such_key: 1\n");
  } catch (err) {
    cfg = err;
  }
  ok(cfg instanceof ConfigError, "config error class");
  same(cfg instanceof ConfigError && cfg.kind, "UnknownKey", "config kind");
  same(cfg instanceof ConfigError && cfg.line, 2, "config line");
  const freed = new Settings();
  freed.free();
  same(thrown(() => freed.get("constants")).kind, "BadArgument", "freed settings");

  // memory: after many calls, also failed ones, the memory does not grow
  const before = memoryBytes();
  for (let i = 0; i < 2000; i++) {
    kerr.iscoRadiusRg(0.5);
    try {
      kerr.iscoRadiusRg(2);
    } catch (err) {
      /* expected */
    }
    kerr.gravitationalRadius({ value: 10, stdDev: 1 });
  }
  same(memoryBytes(), before, "memory size after 6000 calls");
  const typeCheckOnly = () => {
    // @ts-expect-error ratio inputs must have bigint parts
    kerr.horizonRadiusRgRatio({ num: 1, den: 2 });
    // @ts-expect-error a rounded JavaScript number is not an exact integer input
    kerr.gravitationalRadiusRatio(10);
    // @ts-expect-error I64 takes integers only
    kerr.gravitationalRadiusI64({ num: 1n, den: 2n });
    // @ts-expect-error F32 takes numbers only
    kerr.horizonRadiusRgF32(1n);
    // @ts-expect-error a text is not a number
    kerr.iscoRadiusRg("0.5");
    // @ts-expect-error a function without settings has no options
    kerr.iscoRadiusRg(0.5, { settings: new Settings() });
    // @ts-expect-error the mode is a text
    remnant.qnmQualityFactor(1, 0.5);
  };
  void typeCheckOnly;
}

