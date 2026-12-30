"""Register of the sources and methods of the public functions.

  python3 -I tools/bibliography.py --check [--root DIR]
  python3 -I tools/bibliography.py --write [--root DIR]

Files (see docs/bibliography/README.md):
  docs/bibliography/works.toml, functions.toml, first-gaps.txt, docs/missing-citations.txt,
  docs/methods/<module>.md.
--write makes docs/bibliography/works.bib, docs/pages/bibliography.md, the `# References` part of the
rustdoc of each registered function, a Sources block in docs/pages/functions.md and one README line.
--check fails (exit 1) with one line for each problem; the line names the function and what to write.
"""
import re
import sys
import tomllib
from operator import itemgetter
from pathlib import Path

KINDS = {"published", "textbook", "derived", "definition", "algorithm", "constants", "same-as"}
READS = ("none", "via", "direct")
ROLES = {"formula", "algorithm", "constants", "range", "see-also"}
BEGIN, END = "<!-- bibliography:begin -->", "<!-- bibliography:end -->"
REF_HEAD = "/// # References"
MACRO = r"\bplain\s+(\w+),\s*(?:with\s+(\w+),\s*)?u\s+(\w+),\s*propagate\s+(\w+),"


def slug(heading):
    return re.sub(r"[^\w\- ]", "", heading.strip().lower()).replace(" ", "-")


def read_lines(path):
    if not path.exists():
        return []
    return [x for x in path.read_text().splitlines() if x.strip() and not x.startswith("#")]


def read_tsv(path):
    out = {}
    for line in read_lines(path):
        name, _, reason = line.partition("\t")
        out[name.strip()] = reason.strip()
    return out


def scan_file(path, root, found, types):
    text = path.read_text()
    rel = path.relative_to(root).as_posix()
    owner = None
    for i, line in enumerate(text.split("\n")):
        if line.startswith(("impl", "}")):
            owner = None
        m = re.match(r"impl(?:<[^>]*>)?\s+([A-Za-z_]\w*)(?:<[^>]*>)?\s*(?:\{|where)", line)
        if m:
            owner = m.group(1)
            types.add(owner)
        m = re.match(r"(\s*)pub (?:const )?fn (\w+)", line)
        if m:
            indent, name = m.groups()
            if indent == "":
                found[name] = (rel, i)
            elif len(indent) == 4 and owner:
                found[f"{owner}::{name}"] = (rel, i)
    for m in re.finditer(MACRO, text):
        for g in m.groups():
            if g and g not in found:
                found[g] = (rel, -1)


def scan_source(root):
    """Public functions of src/**/*.rs: name -> (file, line index). Name is `f` or `Type::f`.
    Macro-written functions are found from the `plain/with/u/propagate` words of a macro call (line -1)."""
    found = {}
    types = set()
    for path in sorted((root / "src").rglob("*.rs")):
        scan_file(path, root, found, types)
    return found, types


def load(root):
    d = root / "docs"
    works = tomllib.loads((d / "bibliography/works.toml").read_text()) if (d / "bibliography/works.toml").exists() else {}
    funcs = tomllib.loads((d / "bibliography/functions.toml").read_text()) if (d / "bibliography/functions.toml").exists() else {}
    return works, funcs, read_tsv(d / "missing-citations.txt"), set(read_lines(d / "bibliography/first-gaps.txt"))


def headings(root, method):
    """The set of slugs of the file of a method link `docs/methods/<module>.md#<heading>`."""
    path, _, anchor = method.partition("#")
    f = root / path
    if not f.exists():
        return None, anchor
    slugs = set()
    for line in f.read_text().splitlines():
        m = re.match(r"#{1,6}\s+(.*)", line)
        if m:
            slugs.add(slug(m.group(1)))
    return slugs, anchor


def section_text(root, method):
    path, _, anchor = method.partition("#")
    lines = (root / path).read_text().splitlines()
    out, on = [], False
    for line in lines:
        m = re.match(r"(#{1,6})\s+(.*)", line)
        if m:
            if on:
                break
            on = slug(m.group(2)) == anchor
            continue
        if on:
            out.append(line)
    return "\n".join(out).strip()


def is_complete(name, funcs, root, seen=()):
    f = funcs.get(name)
    if f is None or name in seen:
        return False
    kind = f.get("kind")
    if kind == "same-as":
        return is_complete(f.get("of", ""), funcs, root, (*seen, name))
    if kind in ("definition", "derived"):
        slugs, anchor = headings(root, f.get("method", "")) if f.get("method") else (None, "")
        return bool(slugs and anchor in slugs and section_text(root, f["method"]))
    for r in f.get("refs", []):
        if r.get("read") in ("direct", "via") and r.get("locator", "") not in ("", "missing"):
            return True
    return False


def covers(funcs, name):
    if name in funcs:
        return name
    if "::" in name and f"{name.split('::')[0]}::*" in funcs:
        return f"{name.split('::')[0]}::*"
    return None


def check_entry(name, f, funcs, root, err):
    kind = f.get("kind")
    if kind not in KINDS:
        err.append(f"{name}: kind {kind!r} is not one of {sorted(KINDS)}. Write one of them")
        return False
    if kind == "same-as":
        if f.get("of", "") not in funcs:
            err.append(f"{name}: `of` must name a function that has an entry. Write of = \"<plain function>\"")
        if f.get("refs"):
            err.append(f"{name}: a same-as entry has no refs. Remove them")
        return True
    m = f.get("method", "")
    slugs, anchor = headings(root, m) if m else (None, "")
    if not m or slugs is None:
        err.append(f"{name}: method file missing. Write method = \"docs/methods/<module>.md#<heading>\" and the file")
    elif anchor not in slugs:
        err.append(f"{name}: heading #{anchor} is not in {m.split('#')[0]}. Write the section")
    return True


def check_ref(name, r, works, err):
    w = r.get("work", "")
    if w not in works:
        err.append(f"{name}: ref names the work {w!r}, which is not in works.toml. Add the work or write the right key")
    read = r.get("read")
    if read not in READS:
        err.append(f"{name}: ref to {w} has read {read!r}. Write direct, via or none")
    if r.get("role") not in ROLES:
        err.append(f"{name}: ref to {w} has role {r.get('role')!r}. Write one of {sorted(ROLES)}")
    if read == "via" and r.get("via", "") not in works:
        err.append(f"{name}: ref to {w} has read via but no `via` work key. Write via = \"<key of the work that was read>\"")
    if read in ("direct", "via") and r.get("locator", "") in ("", "missing"):
        err.append(f"{name}: ref to {w} has read {read} but no locator. Write the locator (page, equation or section) that was read")


def check_functions(root, works, funcs, gaps, found, types, err):
    for name, f in sorted(funcs.items()):
        base = name.split("::")[0]
        if name.endswith("::*"):
            if base not in types:
                err.append(f"{name}: the type {base} does not exist in src/. Remove the entry")
        elif name not in found:
            err.append(f"{name}: no public function of this name in src/. Remove the entry or write the right name")
        if not check_entry(name, f, funcs, root, err):
            continue
        for r in f.get("refs", []):
            check_ref(name, r, works, err)
        complete = is_complete(name, funcs, root)
        if complete and name in gaps:
            err.append(f"{name}: it is complete. Remove it from docs/missing-citations.txt")
        if not complete and name not in gaps:
            err.append(f"{name}: it is not complete. Add the name and the reason to docs/missing-citations.txt, or finish the entry")


def check_gaps(funcs, gaps, first, found, err):
    for name in sorted(gaps):
        if name not in first:
            err.append(f"{name}: the gap list may not grow. Complete the entry; docs/bibliography/first-gaps.txt only gets shorter")
        if name not in found and not name.endswith("::*") and name not in funcs:
            err.append(f"{name}: no public function of this name in src/. Remove it from docs/missing-citations.txt")
    for name in sorted(first):
        if name not in found:
            err.append(f"{name}: no public function of this name in src/. Remove it from docs/bibliography/first-gaps.txt")


def check_spec_file(p, works, funcs, err):
    cm = re.search(r"^citation:\s*(.*)$", p.read_text(), re.MULTILINE)
    if not cm:
        return
    cite = cm.group(1)
    fname = p.stem
    for wm in re.finditer(r"work:\s*(\w+)", cite):
        key = wm.group(1)
        if key not in works:
            err.append(f"{fname}: spec citation names work {key}, which is not in works.toml")
            continue
        rd = re.search(r"read:\s*(direct|via|none)", cite)
        refs = [r for r in funcs.get(fname, {}).get("refs", []) if r.get("work") == key]
        if not refs:
            err.append(f"{fname}: spec citation names work {key} but functions.toml has no ref to it")
        elif rd and READS.index(rd.group(1)) > READS.index(refs[0].get("read", "none")):
            err.append(f"{fname}: spec citation says read {rd.group(1)} for {key}; the register says {refs[0].get('read')}. Write no more than the register")


def check(root):
    works, funcs, gaps, first = load(root)
    found, types = scan_source(root)
    err = []
    err.extend(
        f"{name}: no entry. Write an entry in docs/bibliography/functions.toml, or add the name and a reason to docs/missing-citations.txt"
        for name in sorted(found)
        if covers(funcs, name) is None and name not in gaps
    )
    check_functions(root, works, funcs, gaps, found, types, err)
    check_gaps(funcs, gaps, first, found, err)
    spec = root / "spec/functions"
    if spec.exists():
        for p in sorted(spec.glob("*.yaml")):
            check_spec_file(p, works, funcs, err)
    for rel, want in generate(root, works, funcs, gaps, found).items():
        p = root / rel
        have = p.read_text() if p.exists() else None
        if have != want:
            err.append(f"{rel}: differs from the output of --write. Run: python3 -I tools/bibliography.py --write")
    return err


# ----------------------------------------------------------------------------------------------
def work_line(w):
    who = "; ".join(w.get("authors", []))
    parts = [f"{who} ({w.get('year', '')}). {w.get('title', '')}."]
    if w.get("container"):
        c = w["container"]
        if w.get("volume"):
            c += f" {w['volume']}"
        if w.get("issue"):
            c += f"({w['issue']})"
        if w.get("pages"):
            c += f", {w['pages']}"
        parts.append(c + ".")
    if w.get("publisher"):
        parts.append(w["publisher"] + ".")
    if w.get("doi"):
        parts.append(f"doi:{w['doi']}.")
    elif w.get("url"):
        parts.append(w["url"])
    return " ".join(parts)


def bib(works):
    out = ["% Generated by tools/bibliography.py --write. Do not edit by hand.\n"]
    for key, w in works.items():
        typ = {"paper": "article", "book": "book", "report": "techreport"}.get(w.get("kind"), "misc")
        out.append(f"@{typ}{{{key},")
        out.append("  author = {" + " and ".join(w.get("authors", [])) + "},")
        out.append("  title = {" + w.get("title", "") + "},")
        out.append(f"  year = {{{w.get('year', '')}}},")
        for src, dst in (("container", "journal"), ("volume", "volume"), ("issue", "number"), ("pages", "pages"),
                         ("publisher", "publisher"), ("edition", "edition"), ("doi", "doi"), ("url", "url")):
            if w.get(src):
                out.append(f"  {dst} = {{{w[src]}}},")
        out.append("}\n")
    return "\n".join(out)


READ_WORDS = {
    "direct": "the source was read",
    "via": "read through another work",
    "none": "nobody has read it yet",
}


def ref_text(r, works):
    w = works.get(r.get("work", ""), {})
    who = (w.get("authors") or ["?"])[0].split(",")[0]
    more = " et al." if len(w.get("authors", [])) > 2 else (" and " + w["authors"][1].split(",")[0] if len(w.get("authors", [])) == 2 else "")
    loc = r.get("locator", "missing")
    read = r.get("read", "none")
    via = f" (via {r.get('via', '?')})" if read == "via" else ""
    return f"{who}{more} {w.get('year', '')}, {loc}; {r.get('role', '')}; read: {read}{via}"


def func_summary(f, gaps, works, name):
    kind = f.get("kind")
    if kind == "same-as":
        return f"same as `{f.get('of')}`"
    bits = [kind]
    for r in f.get("refs", []):
        bits.append(ref_text(r, works))
    if name in gaps:
        bits.append(f"incomplete: {gaps[name]}")
    return "; ".join(bits)


def rustdoc_block(name, f, gaps, works):
    pre = "///"
    out = [pre, REF_HEAD, pre]
    kind = f.get("kind")
    if kind == "same-as":
        out.append(f"/// Same as `{f.get('of')}` in value, units, range and errors; see its method and sources.")
        return out
    if f.get("method"):
        out.append(f"/// Method: `{f['method']}`.")
    if not f.get("refs"):
        out.append(f"/// Kind: {kind}; the method section gives the source or the derivation.")
    for r in f.get("refs", []):
        out.append(f"/// - {ref_text(r, works)}.")
    if name in gaps:
        out.extend([pre, f"/// Source gap: {gaps[name]}."])
    return out


def apply_rustdoc(text, found_in_file, blocks):
    """found_in_file: list of (name, line index of `pub fn`). blocks: name -> list of lines."""
    lines = text.split("\n")
    for name, idx in sorted(found_in_file, key=lambda x: -x[1]):
        if name not in blocks or idx < 0:
            continue
        # skip back over attributes to the end of the doc comment
        j = idx - 1
        while j >= 0 and lines[j].lstrip().startswith("#["):
            j -= 1
        end = j  # last doc line (inclusive)
        if end < 0 or not lines[end].lstrip().startswith("///"):
            continue
        ind = lines[idx][: len(lines[idx]) - len(lines[idx].lstrip())]
        start = end
        while start - 1 >= 0 and lines[start - 1].lstrip().startswith("///"):
            start -= 1
        doc = lines[start:end + 1]
        for k, d in enumerate(doc):
            if d.strip() == REF_HEAD:
                doc = doc[:k]
                while doc and doc[-1].strip() == "///":
                    doc.pop()
                break
        # a doc comment that ends in a code block stays closed; we append after it
        lines[start:end + 1] = doc + [ind + b for b in blocks[name]]
    return "\n".join(lines)


def bibliography_page(works, funcs):
    users = {}
    for name, f in funcs.items():
        for r in f.get("refs", []):
            users.setdefault(r.get("work"), []).append((name, r))
    page = ["# Bibliography", "", "Generated by `tools/bibliography.py --write` from `docs/bibliography/`. Do not edit by hand.",
            "A work with the read state `none` was not read by the authors of this library: its data are checked, its content is not.", ""]
    for key, w in works.items():
        page += [f"## {key}", "", work_line(w), "", f"Publication data checked: {w.get('checked', 'no')}.", ""]
        u = users.get(key, [])
        if u:
            page += ["Used by:", ""]
            for name, r in sorted(u, key=itemgetter(0)):
                page.append(f"- `{name}`: {r.get('locator', 'missing')} ({r.get('role')}); {READ_WORDS.get(r.get('read'), '?')}.")
        else:
            page.append("No function uses this work yet.")
        page.append("")
    return "\n".join(page)


def functions_block(funcs, gaps, works):
    lines = [BEGIN, "", "## Sources of the functions", "",
             "Sources: for each function, where its method comes from and how it works inside (generated).", ""]
    for name in sorted(funcs):
        f = funcs[name]
        if f.get("kind") == "same-as":
            lines.append(f"- `{name}`. Sources: same as `{f.get('of')}`.")
            continue
        m = f.get("method", "")
        mfile = m.split("#")[0].split("/")[-1]
        link = f" Method: [{mfile}](../methods/{mfile}#{m.partition('#')[2]})." if m else ""
        lines.append(f"- `{name}`. Sources: {func_summary(f, gaps, works, name)}.{link}")
    return "\n".join([*lines, "", END])


def generate(root, works, funcs, gaps, found):
    out = {"docs/bibliography/works.bib": bib(works), "docs/pages/bibliography.md": bibliography_page(works, funcs)}
    by_file = {}
    for name, (rel, idx) in found.items():
        if name in funcs:
            by_file.setdefault(rel, []).append((name, idx))
    for rel, items in by_file.items():
        blocks = {n: rustdoc_block(n, funcs[n], gaps, works) for n, _ in items}
        out[rel] = apply_rustdoc((root / rel).read_text(), items, blocks)
    fm = root / "docs/pages/functions.md"
    if fm.exists():
        out["docs/pages/functions.md"] = replace_block(fm.read_text(), functions_block(funcs, gaps, works))
    rd = root / "README.md"
    if rd.exists():
        total = len(found)
        complete = sum(1 for n in found if covers(funcs, n) and is_complete(covers(funcs, n), funcs, root))
        line = (f"{BEGIN}\nSources and methods: {complete} of {total} public functions have a complete entry "
                f"(source read or derivation written); the others are listed with the reason in "
                f"[docs/missing-citations.txt](docs/missing-citations.txt). See [docs/pages/bibliography.md](docs/pages/bibliography.md).\n{END}")
        out["README.md"] = replace_block(rd.read_text(), line)
    return out


def replace_block(text, block):
    if BEGIN in text and END in text:
        a = text.index(BEGIN)
        b = text.index(END) + len(END)
        return text[:a] + block + text[b:]
    return text.rstrip("\n") + "\n\n" + block + "\n"


def write(root):
    works, funcs, gaps, _first = load(root)
    found, _ = scan_source(root)
    for rel, text in generate(root, works, funcs, gaps, found).items():
        p = root / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        if not p.exists() or p.read_text() != text:
            p.write_text(text)
            print("wrote", rel)


def main(argv):
    root = Path(__file__).resolve().parent.parent
    if "--root" in argv:
        root = Path(argv[argv.index("--root") + 1])
    if "--write" in argv:
        write(root)
        return 0
    if "--check" in argv:
        errs = check(root)
        for e in errs:
            print("bibliography:", e)
        if errs:
            print(f"bibliography: {len(errs)} problem(s)")
            return 1
        print("bibliography: register is complete and consistent")
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
