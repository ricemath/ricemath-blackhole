// Coverage: each function of the C header has an Excel function (plain form and each uncertain form),
// or excel/README.md names it with a reason.
import fs from "node:fs";
import path from "node:path";

export interface Gap { name: string; need: string }

/** The functions of the header: { name -> forms }. A name is `module_short`. */
export function headerFunctions(headerText: string): Map<string, Set<string>> {
  const found = new Map<string, Set<string>>();
  for (const m of headerText.matchAll(/^int32_t rm_blackhole_(\w+)\(/gm)) {
    let name = m[1];
    if (name.startsWith("settings_") || name.startsWith("batch_")) continue;
    // The forms _f32, _ratio and _i64 come with their own task for this language (docs/language-coverage.md).
    if (/_(f32|ratio|i64)$/.test(name)) continue;
    let form = "plain";
    for (const suffix of ["propagate", "u", "with"]) {
      if (name.endsWith(`_${suffix}`)) { form = suffix; name = name.slice(0, -suffix.length - 1); break; }
    }
    if (!found.has(name)) found.set(name, new Set());
    found.get(name)!.add(form);
  }
  if (found.size === 0) throw new Error("coverage: no function found in the C header");
  return found;
}

/** Gaps of the folder `excelDir` against the header. A gap names the function. */
export function coverageGaps(headerText: string, excelDir: string): Gap[] {
  const meta = JSON.parse(fs.readFileSync(path.join(excelDir, "generated", "functions.json"), "utf8")) as
    { functions: { id: string; parameters: { name: string }[] }[] };
  const ids = new Map(meta.functions.map((f) => [f.id, f]));
  const readme = fs.readFileSync(path.join(excelDir, "README.md"), "utf8");
  const gaps: Gap[] = [];
  for (const [name, forms] of headerFunctions(headerText)) {
    const id = name.toUpperCase();
    // A name in the README with a reason ("not available because ...") is allowed; "not written yet" is not.
    const named = (need: string) => readme.split("\n").some((l: string) => l.includes(`\`${need}\``) && /not available because \w+/.test(l) && !/not written yet/i.test(l));
    if (!ids.has(id) && !named(id)) gaps.push({ name, need: id });
    if (forms.has("with") && !ids.get(id)?.parameters.some((p) => p.name === "settings") && !named(`${id}_WITH`)) {
      gaps.push({ name, need: `${id} with the argument settings` });
    }
    if (forms.has("u") && !ids.has(`${id}_U`) && !named(`${id}_U`)) gaps.push({ name, need: `${id}_U` });
    if (forms.has("propagate")) {
      const u = ids.get(`${id}_U`);
      if (!u?.parameters.some((p) => p.name === "correlation") && !named(`${id}_U`)) {
        gaps.push({ name, need: `${id}_U with the argument correlation` });
      }
    }
  }
  return gaps;
}
