#!/usr/bin/env python3
"""Check the vendored copy of the shared number crate against its SNAPSHOT file.

Usage: check_core_snapshot.py [folder]   (default: vendor/generated/num-core)
       check_core_snapshot.py --self-test

Each `file <sha256> <path>` line of SNAPSHOT must match one regular file. A missing, extra,
changed or linked file is refused and named.
"""
import hashlib
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT = ROOT / "vendor" / "generated" / "num-core"


def _listed(snap):
    listed = {}
    for line in snap.read_text(encoding="utf-8").splitlines():
        parts = line.split(" ", 2)
        if parts[0] == "file" and len(parts) == 3:
            listed[parts[2]] = parts[1]
    return listed


def _scan(folder):
    errors, present = [], set()
    for full in folder.rglob("*"):
        rel = full.relative_to(folder).as_posix()
        if full.is_symlink():
            errors.append(f"{rel}: is a link")
        elif full.is_file() and rel != "SNAPSHOT":
            present.add(rel)
    return errors, present


def check(folder):
    folder = Path(folder)
    snap = folder / "SNAPSHOT"
    if not snap.is_file():
        return ["SNAPSHOT: missing"]
    listed = _listed(snap)
    errors, present = _scan(folder)
    for rel in sorted(listed):
        full = folder / rel
        if full.is_symlink():
            continue
        if rel not in present:
            errors.append(f"{rel}: missing")
        elif hashlib.sha256(full.read_bytes()).hexdigest() != listed[rel]:
            errors.append(f"{rel}: changed")
    errors.extend(f"{rel}: extra" for rel in sorted(present - set(listed)))
    return errors


def self_test():
    work = ROOT / "target" / "check_core_snapshot_selftest"
    shutil.rmtree(work, ignore_errors=True)
    work.mkdir(parents=True)

    def fresh():
        dest = work / "copy"
        shutil.rmtree(dest, ignore_errors=True)
        shutil.copytree(DEFAULT, dest)
        return dest

    try:
        dest = fresh()
        assert check(dest) == [], check(dest)
        with (dest / "src" / "measured.rs").open("ab") as fh:
            fh.write(b" ")
        assert check(dest) == ["src/measured.rs: changed"], check(dest)
        dest = fresh()
        (dest / "src" / "rules.rs").unlink()
        assert check(dest) == ["src/rules.rs: missing"], check(dest)
        dest = fresh()
        (dest / "src" / "extra.rs").write_text("\n")
        assert check(dest) == ["src/extra.rs: extra"], check(dest)
        dest = fresh()
        (dest / "src" / "link.rs").symlink_to("lib.rs")
        assert check(dest) == ["src/link.rs: is a link"], check(dest)
    finally:
        shutil.rmtree(work, ignore_errors=True)
    print("check_core_snapshot self-test ok")


def main(argv):
    if argv[1:] == ["--self-test"]:
        self_test()
        return 0
    folder = argv[1] if len(argv) > 1 else DEFAULT
    errors = check(folder)
    for e in errors:
        print(f"check_core_snapshot: {e}", file=sys.stderr)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
