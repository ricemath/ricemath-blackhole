#!/usr/bin/env python3
"""Writes go/settings_gen.go from spec/settings.tsv, spec/constants.tsv and spec/calibrations/shipped.tsv.

Usage: python3 -I tools/gen_go.py [--check]
No constant, default or calibration value is typed here: each one is read from the files of spec/.
The only rules written here are the validity ranges of the coefficient names (see RULES).
"""
import math
import os
import re
import subprocess
import sys
from fractions import Fraction

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
OUT = os.path.join(ROOT, "go", "settings_gen.go")
INF = float("inf")
# Validity of one coefficient by its name: (low, high, low excluded, high excluded).
RULES = {
    "scatter": (0.0, INF, False, False),
    "slope": (0.0, INF, False, False),
    "threshold_density_cm3": (0.0, INF, True, False),
    "radiative_efficiency": (0.0, 1.0, True, True),
    "coupling_efficiency": (0.0, 1.0, True, False),
    "valid_min.eccentricity": (0.0, INF, False, False),
    "valid_max.eccentricity": (0.0, INF, True, False),
    "valid_min.spin_final": (0.0, 1.0, False, False),
    "valid_max.spin_final": (0.0, 1.0, False, False),
}
RULE_PATTERNS = [(r"coefficient_\d", (0.0, INF, False, False)), (r"exponent_\d", (0.0, INF, True, False))]


def rows(path):
    with open(os.path.join(ROOT, path), encoding="utf-8") as handle:
        lines = [x.rstrip("\n") for x in handle if x.strip() and not x.startswith("#")]
    head = lines[0].split("\t")
    return [dict(zip(head, x.split("\t"))) for x in lines[1:]]


def num(text):
    return float(Fraction(text)) if "/" in text else float(text)


def lit(value):
    if value in (INF, -INF) or math.isnan(value):
        sys.exit("gen_go: a value is not finite")
    return repr(value)


def go_str(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def bound(text, which, body):
    """The range limit of a flat field: excluded when the text says 'Above x' or 'below x'."""
    if text == "-":
        return (INF if which == "max" else -INF), False
    word = "Above" if which == "min" else "below"
    return num(text), bool(re.search(word + " " + re.escape(text) + r"\b", body))


def rule_for(name):
    if name in RULES:
        return RULES[name]
    for pattern, rule in RULE_PATTERNS:
        if re.fullmatch(pattern, name):
            return rule
    return (-INF, INF, False, False)


def collect_sets(constants, shipped):
    sets = {}  # key -> list of (coefficient, value, sd) in file order
    for r in constants:
        sets.setdefault(r["set"], []).append((r["field"], num(r["value"]), num(r["sd"])))
    for r in shipped:
        sets.setdefault(r["key"], []).append((r["coefficient"], num(r["value"]), num(r["sd"])))
    return sets


def collect_slots(settings, sets, fields):
    """Return the slots and the member set keys of each field."""
    slots = []  # (key, coefficient, field index, value, sd, rule)
    for r in settings:
        if r["kind"] == "value":
            lo, lox = bound(r["min"], "min", r["text"])
            hi, hix = bound(r["max"], "max", r["text"])
            slots.append((r["key"], "", -1, num(r["default"]), num(r["sd"]), (lo, hi, lox, hix)))
    by_signature = {}
    for key, coefs in sets.items():
        by_signature.setdefault(tuple(c[0] for c in coefs), []).append(key)
    members = {}
    for index, f in enumerate(fields):
        default = sets[f["default"]]
        members[index] = by_signature[tuple(c[0] for c in default)]
        for coefficient, value, sd in default:
            rule = (0.0, INF, True, False) if f["key"] == "constants" else rule_for(coefficient)
            slots.append((f"{f['key']}.{coefficient}", coefficient, index, value, sd, rule))
    return slots, members


def end(v):
    return "math.Inf(1)" if v == INF else "math.Inf(-1)" if v == -INF else lit(v)


def slot_lines(slots):
    out = ["var slotKeys = [numSlots]string{" + ", ".join(go_str(s[0]) for s in slots) + "}",
           "var slotCoefficients = [numSlots]string{" + ", ".join(go_str(s[1]) for s in slots) + "}",
           "var slotFields = [numSlots]int{" + ", ".join(str(s[2]) for s in slots) + "}",
           "var slotDefaults = [numSlots]Measured{"]
    out += [f"\t{{{lit(s[3])}, {lit(s[4])}}}," for s in slots]
    out += ["}", "var slotRanges = [numSlots]valueRange{"]
    out += [f"\t{{{end(s[5][0])}, {end(s[5][1])}, {str(s[5][2]).lower()}, {str(s[5][3]).lower()}}},"
            for s in slots]
    out.append("}")
    return out


def info_lines(settings, sets):
    out = ["var settingInfos = []SettingInfo{"]
    for r in settings:
        if r["kind"] == "value":
            exact = num(r["sd"]) == 0
        else:
            exact = all(c[2] == 0 for c in sets[r["default"]])
        out.append(f"\t{{Key: {go_str(r['key'])}, Unit: {go_str(r['unit'])}, Citation: {go_str(r['citation'])}, "
                   f"Locator: {go_str(r['locator'])}, Exact: {str(exact).lower()}, Text: {go_str(r['text'])}}},")
    out.append("}")
    return out


def set_lines(sets, owners, fields):
    out = ["var fieldKeys = [numFields]string{" + ", ".join(go_str(f["key"]) for f in fields) + "}",
           "var fieldDefaults = [numFields]string{" + ", ".join(go_str(f["default"]) for f in fields) + "}",
           "var namedSets = map[string]namedSet{"]
    for key in sorted(owners):
        values = ", ".join(f"{go_str(c)}: {{{lit(v)}, {lit(s)}}}" for c, v, s in sets[key])
        out.append(f"\t{go_str(key)}: {{Field: {owners[key]}, Values: map[string]Measured{{{values}}}}},")
    out.append("}")
    return out


def build():
    settings = rows("spec/settings.tsv")
    sets = collect_sets(rows("spec/constants.tsv"), rows("spec/calibrations/shipped.tsv"))
    fields = [r for r in settings if r["kind"] == "set"]
    slots, members = collect_slots(settings, sets, fields)
    owners = {}
    for index, keys in members.items():
        for key in keys:
            if key in owners:
                sys.exit(f"gen_go: the set {key} belongs to two fields")
            owners[key] = index
    out = ["// Code generated by tools/gen_go.py from spec/; DO NOT EDIT.", "", "package blackhole", "",
           'import "math"', "", "const (", f"\tnumSlots  = {len(slots)}", f"\tnumFields = {len(fields)}", ")", ""]
    out += slot_lines(slots) + set_lines(sets, owners, fields) + info_lines(settings, sets)
    raw = "\n".join(out) + "\n"
    try:
        run = subprocess.run(["gofmt"], input=raw, capture_output=True, text=True, check=True)
    except (OSError, subprocess.CalledProcessError) as error:
        sys.exit(f"gen_go: gofmt is required: {error}")
    return run.stdout


def main():
    text = build()
    if "--check" in sys.argv:
        with open(OUT, encoding="utf-8") as handle:
            if handle.read() != text:
                sys.exit("gen_go: go/settings_gen.go differs; run tools/gen_go.py")
        print("gen_go: go/settings_gen.go is current")
        return
    with open(OUT, "w", encoding="utf-8") as handle:
        handle.write(text)


if __name__ == "__main__":
    main()
