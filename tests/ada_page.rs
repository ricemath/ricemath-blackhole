//! The user page ada/README.md and the places that name the Ada library.
use std::fs;

fn read(path: &str) -> String {
    fs::read_to_string(format!("{}/{path}", env!("CARGO_MANIFEST_DIR"))).expect(path)
}

/// The text of a joined file, from `tools/parts.py`, also when `--write` never ran.
fn shown(name: &str) -> String {
    let out = std::process::Command::new("python3")
        .args(["-I", "tools/parts.py", "--show", name])
        .current_dir(env!("CARGO_MANIFEST_DIR"))
        .output()
        .expect("python3 runs");
    assert!(out.status.success(), "parts.py --show {name} fails");
    String::from_utf8_lossy(&out.stdout).into_owned()
}

fn has_word(text: &str, word: &str) -> bool {
    let w = |c: char| c.is_ascii_alphanumeric() || c == '_';
    text.match_indices(word).any(|(i, _)| {
        !text[..i].chars().next_back().is_some_and(w)
            && !text[i + word.len()..].chars().next().is_some_and(w)
    })
}

#[test]
fn page_has_mark_and_sections() {
    let page = read("ada/README.md");
    assert!(page.starts_with("<!-- user-page -->"));
    for h in [
        "## Install",
        "## Example",
        "## Errors",
        "## Uncertainty",
        "## Settings",
        "## Functions",
        "## Release notes",
    ] {
        assert!(page.contains(h), "missing section {h}");
    }
}

#[test]
fn page_has_no_registry_and_no_repository_work_text() {
    let page = read("ada/README.md").to_lowercase();
    for w in [
        "registry",
        "crates.io",
        "not written yet",
        "todo",
        "foundation",
        "milestone",
    ] {
        assert!(!page.contains(w), "page contains {w}");
    }
}

#[test]
fn other_languages_name_ada() {
    for f in [
        "README.md",
        "python/README.md",
        "r/README.md",
        "wasm/js/README.md",
        "docs/python.md",
        "docs/r.md",
        "docs/wasm.md",
        "docs/c-api.md",
        "docs/pages/functions.md",
        "docs/pages/settings.md",
        "docs/pages/calibrations.md",
    ] {
        assert!(read(f).contains("Ada"), "{f} does not name Ada");
    }
}

#[test]
fn changelog_has_the_ada_page_line() {
    assert!(shown("CHANGELOG.md").contains("user page `ada/README.md`"));
}

#[test]
fn each_header_function_is_listed_or_has_a_reason() {
    let header = read("capi/include/ricemath_blackhole.h");
    let page = read("ada/README.md").to_lowercase();
    let mut count = 0;
    for part in header.split("rm_blackhole_").skip(1) {
        let name: String = part
            .chars()
            .take_while(|c| c.is_ascii_alphanumeric() || *c == '_')
            .collect();
        if !part[name.len()..].starts_with('(') {
            continue;
        }
        count += 1;
        let listed = page.contains(&format!("- `{name}`:")) || has_word(&page, &name);
        assert!(listed, "{name} is not on the Ada page");
    }
    assert!(count > 100);
}

#[test]
fn offline_build_uses_gprbuild_without_alire_resolution() {
    let script = read("ada/gate.sh");
    assert!(script.contains("gprbuild -q -p -P ricemath_blackhole.gpr"));
    assert!(script.contains("gprbuild -q -p -P tests/ricemath_blackhole_tests.gpr"));
    assert!(script.contains("./tests/bin/run_tests"));
    assert!(script.contains("gprbuild -q -p -P \"$EXDIR/example.gpr\""));
    assert!(!script.contains("alr --non-interactive"));
}
