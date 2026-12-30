//! Policy of `unsafe` code: the two lint lines and the one `unsafe_code` exception in src/lib.rs, a
//! feature gate on the module, and a SAFETY comment on each `unsafe` block.

use std::fs;
use std::path::{Path, PathBuf};

const FORBID: &str = "#![cfg_attr(not(feature = \"simd\"), forbid(unsafe_code))]";
const DENY: &str = "#![cfg_attr(feature = \"simd\", deny(unsafe_code))]";

fn sources(dir: &Path, out: &mut Vec<PathBuf>) {
    for entry in fs::read_dir(dir).unwrap() {
        let path = entry.unwrap().path();
        if path.is_dir() {
            sources(&path, out);
        } else if path.extension().is_some_and(|e| e == "rs") {
            out.push(path);
        }
    }
}

fn all() -> Vec<(PathBuf, String)> {
    let mut paths = Vec::new();
    sources(
        &Path::new(env!("CARGO_MANIFEST_DIR")).join("src"),
        &mut paths,
    );
    paths.sort();
    paths
        .into_iter()
        .map(|p| {
            let t = fs::read_to_string(&p).unwrap();
            (p, t)
        })
        .collect()
}

fn lib(files: &[(PathBuf, String)]) -> &str {
    &files
        .iter()
        .find(|(p, _)| p.ends_with("src/lib.rs"))
        .unwrap()
        .1
}

#[test]
fn lib_has_the_two_lint_lines() {
    let files = all();
    let text = lib(&files);
    assert!(text.lines().any(|l| l == FORBID), "missing: {FORBID}");
    assert!(text.lines().any(|l| l == DENY), "missing: {DENY}");
}

#[test]
fn only_the_simd_module_has_an_unsafe_code_exception() {
    for (path, text) in all() {
        let in_lib = path.ends_with("src/lib.rs");
        for (n, line) in text.lines().enumerate() {
            let t = line.trim_start();
            let exception = t.contains("allow(unsafe_code") || t.contains("expect(unsafe_code");
            if exception {
                assert!(
                    in_lib,
                    "{}:{}: unsafe_code exception outside src/lib.rs",
                    path.display(),
                    n + 1
                );
            }
        }
    }
}

#[test]
fn module_simd_is_behind_the_feature() {
    let files = all();
    let lines: Vec<&str> = lib(&files).lines().collect();
    let at = lines
        .iter()
        .position(|l| *l == "mod simd;")
        .expect("mod simd; missing");
    // The attributes above the line (rustfmt may wrap them) up to the previous blank line or item.
    let mut start = at;
    while start > 0 && {
        let l = lines[start - 1];
        l.starts_with("#[") || l.starts_with(' ') || l.starts_with(')')
    } {
        start -= 1;
    }
    let attributes: String = lines[start..at].concat().split_whitespace().collect();
    assert!(
        attributes.starts_with("#[cfg(feature=\"simd\")]"),
        "mod simd; has no cfg(feature = simd)"
    );
    assert!(
        attributes.contains("expect(unsafe_code"),
        "mod simd; has no unsafe_code exception"
    );
}

#[test]
fn each_unsafe_block_has_a_safety_comment() {
    for (path, text) in all() {
        let lines: Vec<&str> = text.lines().collect();
        for (n, line) in lines.iter().enumerate() {
            let t = line.trim_start();
            if t.starts_with("//") {
                continue;
            }
            let block = t.contains("unsafe {") || t.ends_with("unsafe");
            if block {
                // The comment is on a line above, or inside the block, before any code.
                let before = lines[..n]
                    .iter()
                    .rev()
                    .take(4)
                    .any(|l| l.contains("SAFETY:"));
                let inside = lines[n..]
                    .iter()
                    .skip(1)
                    .take(3)
                    .any(|l| l.contains("SAFETY:"));
                let same = line.contains("SAFETY:");
                assert!(
                    before || inside || same,
                    "{}:{}: unsafe block without SAFETY comment",
                    path.display(),
                    n + 1
                );
            }
        }
    }
}
