"""Writes the generated files of the Excel (Office.js) package excel/ from the C header.

Usage: gen_excel.py          write the files
       gen_excel.py --check  fail when a committed file differs (the gate uses this)

Files in excel/generated/: table.ts (one row for each function), functions.json (the Office.js
metadata) and manifest.xml (the add-in manifest). Input: capi/include/ricemath_blackhole.h and
spec/functions/<name>.yaml, read with the helpers of tools/gen_pywrap.py.
"""
import csv
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

OUT = ROOT / "excel" / "generated"
BANNER = "Written by tools/gen_excel.py from capi/include/ricemath_blackhole.h. Do not edit."
NAMESPACE = "RICEMATH.BLACKHOLE"


def camel(rust):
    head, *tail = rust.split("_")
    return head + "".join(p[:1].upper() + p[1:] for p in tail)


def entries():
    """[{id, module, short, js, args, text, with, u}] in the order of the modules."""
    found = pw.parse_header()
    rows = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            u = None
            # The WebAssembly build has no uncertain form for a function with a mode key: excel/README.md says so.
            if "u" in forms and not mode:
                u = "settings" if forms["u"][0].startswith("const rm_blackhole_settings*") else "nosettings"
            spec = pw.spec_of(short)
            rows.append({
                "id": f"{module}_{short}".upper(), "module": module, "short": short, "js": camel(short),
                "args": args, "text": mode, "with": "with" in forms, "u": u,
                "propagate": "propagate" in forms and not mode,
                "formula": spec.get("formula", short), "units": spec.get("units", "SI"),
            })
    return rows


def render_table(rows):
    out = [f"// {BANNER}", "import type { Entry } from \"../src/types.ts\";", "", "export const TABLE: Entry[] = ["]
    for r in rows:
        out.append("  " + json.dumps({k: r[k] for k in ("id", "module", "js", "args", "text", "with", "u", "propagate")},
                                      separators=(", ", ": ")) + ",")
    with (ROOT / "spec" / "settings.tsv").open() as source:
        keys = [row["key"] for row in csv.DictReader(source, delimiter="\t") if row["kind"] == "value"]
    out += ["];", "", "// Numeric fields outside named sets must also survive worksheet YAML round trips.",
            "export const VALUE_SETTINGS: string[] = " + json.dumps(keys) + ";", ""]
    return "\n".join(out)


def param(name, desc, matrix=False, optional=False):
    p = {"name": name, "description": desc, "dimensionality": "matrix" if matrix else "scalar"}
    if optional:
        p["optional"] = True
    return p


def render_json(rows):
    fns = []
    for r in rows:
        desc = f"{r['formula']} Units: {r['units']}."
        params = [param(a, f"Input {a}.", matrix=True) for a in r["args"]]
        if r["text"]:
            params.insert(0, param("mode_key", "Key of the mode, for example berti06_l2_m2_n0.", matrix=True))
        if r["with"]:
            params.append(param("settings", "Optional settings as YAML text.", optional=True))
        fns.append({"id": r["id"], "name": r["id"], "description": desc, "parameters": params,
                    "result": {"dimensionality": "matrix"}, "options": {"requiresAddress": False}})
        if r["u"] is not None:
            up = [param(a, f"Value of {a}.") for a in r["args"]]
            up += [param(f"{a}_std_dev", f"Standard deviation of {a}.") for a in r["args"]]
            up.append(param("correlation", "Optional correlation matrix of the inputs.", matrix=True, optional=True))
            up.append(param("settings", "Optional settings as YAML text.", optional=True))
            fns.append({"id": r["id"] + "_U", "name": r["id"] + "_U",
                        "description": desc + " Gives one row: value, std_dev, note.",
                        "parameters": up, "result": {"dimensionality": "matrix"}, "options": {"requiresAddress": False}})
    for fid, desc, params in SETTINGS_FUNCTIONS:
        fns.append({"id": fid, "name": fid, "description": desc, "parameters": params,
                    "result": {"dimensionality": "matrix"}, "options": {"requiresAddress": False}})
    return json.dumps({"allowCustomDataForDataTypeAny": True, "functions": fns}, indent=2) + "\n"


SETTINGS_FUNCTIONS = [
    ("SETTINGS_DEFAULT", "Built-in settings as YAML text, independent of the worksheet default.", []),
    ("SETTINGS_APPLY_YAML", "Applies YAML to a copy of settings; gives the resulting YAML text.",
     [param("text", "YAML text to apply."), param("settings", "Base settings as YAML text.", optional=True)]),
    ("SETTINGS_GET", "One setting as a row: value, std_dev.",
     [param("key", "Setting key."), param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS_SET", "Changes one numeric setting in a copy; gives YAML text.",
     [param("key", "Setting key."), param("value", "Finite numeric value."),
      param("std_dev", "Standard deviation, zero when omitted.", optional=True),
      param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS_SET_FRACTION", "Changes one setting to an exact fraction in a copy; gives YAML text.",
     [param("key", "Setting key."), param("numerator", "Exact integer numerator."),
      param("denominator", "Positive exact integer denominator."),
      param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS_SET_NAMED", "Selects a named calibration or constants set in a copy; gives YAML text.",
     [param("key", "Set field key."), param("set_key", "Named set key."),
      param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS_FINGERPRINT", "The unsigned 64-bit settings fingerprint as decimal text, without rounding.",
     [param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS_VALIDATE", "True when settings are valid; invalid settings give an error.",
     [param("settings", "Settings as YAML text.", optional=True)]),
    ("SETTINGS", "The settings that the library uses with no settings argument, as YAML text.", []),
    ("SETTINGS_FROM_YAML", "Settings from YAML text (the text of a file), as YAML text.",
     [param("text", "YAML text of the settings.")]),
    ("SETTINGS_FROM_ENV", "Settings from lines NAME=value of the variables RICEMATH_BLACKHOLE_*, as YAML text.",
     [param("text", "Lines of the variables.")]),
    ("SETTINGS_SET_DEFAULT", "Sets the default settings from YAML text; gives the new default as YAML text.",
     [param("text", "YAML text of the settings.")]),
    ("SETTINGS_YAML", "Writes settings as YAML text.", [param("settings", "Settings as YAML text.", optional=True)]),
    ("DESCRIBE_SETTINGS", "Table of the settings: key, value, std_dev.",
     [param("settings", "Settings as YAML text.", optional=True)]),
]


def render_manifest():
    return f"""<?xml version="1.0" encoding="UTF-8"?>
<!-- {BANNER} -->
<OfficeApp xmlns="http://schemas.microsoft.com/office/appforoffice/1.1"
           xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
           xmlns:bt="http://schemas.microsoft.com/office/officeappbasictypes/1.0"
           xmlns:ov="http://schemas.microsoft.com/office/taskpaneappversionoverrides"
           xsi:type="TaskPaneApp">
  <Id>6f2f0f0e-5d0f-4a52-9d52-0b1a0b1e0001</Id>
  <Version>0.1.0</Version>
  <ProviderName>Kevin J. Rice</ProviderName>
  <DefaultLocale>en-US</DefaultLocale>
  <DisplayName DefaultValue="ricemath blackhole"/>
  <Description DefaultValue="Black hole formulas as Excel functions in the namespace {NAMESPACE}."/>
  <Hosts><Host Name="Workbook"/></Hosts>
  <DefaultSettings><SourceLocation DefaultValue="https://localhost:3000/taskpane.html"/></DefaultSettings>
  <Permissions>ReadWriteDocument</Permissions>
  <VersionOverrides xmlns="http://schemas.microsoft.com/office/taskpaneappversionoverrides" xsi:type="VersionOverridesV1_0">
    <Hosts>
      <Host xsi:type="Workbook">
        <AllFormFactors>
          <ExtensionPoint xsi:type="CustomFunctions">
            <Script><SourceLocation resid="Functions.Script.Url"/></Script>
            <Page><SourceLocation resid="Functions.Page.Url"/></Page>
            <Metadata><SourceLocation resid="Functions.Metadata.Url"/></Metadata>
            <Namespace resid="Functions.Namespace"/>
          </ExtensionPoint>
        </AllFormFactors>
      </Host>
    </Hosts>
    <Resources>
      <bt:Urls>
        <bt:Url id="Functions.Script.Url" DefaultValue="https://localhost:3000/functions.js"/>
        <bt:Url id="Functions.Page.Url" DefaultValue="https://localhost:3000/taskpane.html"/>
        <bt:Url id="Functions.Metadata.Url" DefaultValue="https://localhost:3000/functions.json"/>
      </bt:Urls>
      <bt:ShortStrings>
        <bt:String id="Functions.Namespace" DefaultValue="{NAMESPACE}"/>
      </bt:ShortStrings>
    </Resources>
  </VersionOverrides>
</OfficeApp>
"""


START, END = "<!-- functions:start -->", "<!-- functions:end -->"


def doc_words():
    """{short: (result, range)} from the tables of docs/pages/functions.md."""
    import re
    words = {}
    for line in (ROOT / "docs" / "pages" / "functions.md").read_text().splitlines():
        m = re.match(r"\| `(\w+)\(.*?\)` \| (.*?) \| (.*?) \|\s*$", line)
        if m:
            words[m.group(1)] = (m.group(2), m.group(3))
    return words


def render_functions(rows):
    words = doc_words()
    out = []
    module = None
    for r in rows:
        if r["module"] != module:
            module = r["module"]
            out += ["", f"### Module `{module}`", "", "| Excel function | Inputs | Units | Result | Range |", "|---|---|---|---|---|"]
        result, rng = words.get(r["short"], (r["formula"], ""))
        inputs = ", ".join((["mode_key"] if r["text"] else []) + r["args"])
        form = f"`{r['id']}`" + (f" and `{r['id']}_U`" if r["u"] else "")
        out.append(f"| {form} | {inputs} | {r['units'].replace('|', '/')} | {result} | {rng} |".replace("  ", " "))
    return "\n".join(out) + "\n"


def render_readme(rows):
    path = ROOT / "excel" / "README.md"
    text = path.read_text()
    a, b = text.index(START) + len(START), text.index(END)
    return text[:a] + "\n" + render_functions(rows) + text[b:]


def main():
    rows = entries()
    if not rows:
        sys.exit("gen_excel: no function found in the C header")
    files = {OUT / "table.ts": render_table(rows), OUT / "functions.json": render_json(rows),
             OUT / "manifest.xml": render_manifest(), ROOT / "excel" / "README.md": render_readme(rows)}
    bad = []
    for path, text in files.items():
        if "--check" in sys.argv:
            if not path.is_file() or path.read_text() != text:
                bad.append(str(path.relative_to(ROOT)))
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
    if bad:
        sys.exit("gen_excel: out of date: " + ", ".join(bad))
    print("gen_excel: files are current" if "--check" in sys.argv else f"gen_excel: wrote {len(files)} files")


if __name__ == "__main__":
    main()
