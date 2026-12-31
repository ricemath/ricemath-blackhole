//! Checks of `tools/bibliography.py --check` on a small sample tree.
//! Feature: the register of sources and methods fails with the name of the function and what to write.
//! Each test builds the sample in a folder of the build directory, changes one thing and runs the tool.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

mod tool_present;
use tool_present::tool_present;

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

const LIB: &str = "pub fn alpha(x: f64) -> f64 {\n    x\n}\n\n/// Doc of beta.\npub fn beta(x: f64) -> f64 {\n    x\n}\n\npub fn gamma(x: f64) -> f64 {\n    x\n}\n\npub fn alpha_u(x: f64) -> f64 {\n    x\n}\n";
const WORKS: &str = "[smith2001]\nkind = \"paper\"\nauthors = [\"Smith, A.\"]\ntitle = \"A title\"\nyear = 2001\ncontainer = \"A Journal\"\nchecked = \"no\"\n";
const FUNCS: &str = "[\"alpha\"]\nkind = \"definition\"\nmethod = \"docs/methods/m.md#alpha\"\n\n[\"alpha_u\"]\nkind = \"same-as\"\nof = \"alpha\"\n\n[\"beta\"]\nkind = \"published\"\nmethod = \"docs/methods/m.md#beta\"\nrefs = [{ work = \"smith2001\", locator = \"Eq. 3\", read = \"direct\", role = \"formula\" }]\n\n[\"gamma\"]\nkind = \"published\"\nmethod = \"docs/methods/m.md#gamma\"\nrefs = [{ work = \"smith2001\", locator = \"missing\", read = \"none\", role = \"formula\" }]\n";
const METHODS: &str =
    "## alpha\n\nIt returns x.\n\n## beta\n\nIt returns x (Eq. 3).\n\n## gamma\n\nIt returns x.\n";

fn put(dir: &Path, rel: &str, text: &str) {
    let p = dir.join(rel);
    fs::create_dir_all(p.parent().unwrap()).unwrap();
    fs::write(p, text).unwrap();
}

fn run(dir: &Path, flag: &str) -> (bool, String) {
    let out = Command::new("python3")
        .args(["-I"])
        .arg(root().join("tools/bibliography.py"))
        .arg(flag)
        .arg("--root")
        .arg(dir)
        .output()
        .expect("python3 runs");
    (
        out.status.success(),
        String::from_utf8_lossy(&out.stdout).into_owned(),
    )
}

/// A valid sample, with its generated files written. `None` when python3 is missing.
fn sample(name: &str) -> Option<PathBuf> {
    if !tool_present("python3", "--version") {
        return None;
    }
    let dir = root().join("target").join("bibliography-tests").join(name);
    let _ = fs::remove_dir_all(&dir);
    put(&dir, "src/lib.rs", LIB);
    put(&dir, "docs/bibliography/works.toml", WORKS);
    put(&dir, "docs/bibliography/functions.toml", FUNCS);
    put(&dir, "docs/methods/m.md", METHODS);
    put(
        &dir,
        "docs/missing-citations.txt",
        "gamma\tonly a source that nobody read\n",
    );
    put(&dir, "docs/bibliography/first-gaps.txt", "gamma\n");
    let (ok, text) = run(&dir, "--write");
    assert!(ok, "{text}");
    Some(dir)
}

fn must_fail(dir: &Path, words: &[&str]) {
    let (ok, text) = run(dir, "--check");
    assert!(!ok, "the check must fail:\n{text}");
    for w in words {
        assert!(text.contains(w), "the message must contain {w:?}:\n{text}");
    }
}

#[test]
fn valid_sample_passes_and_rustdoc_is_written() {
    let Some(dir) = sample("valid") else { return };
    let (ok, text) = run(&dir, "--check");
    assert!(ok, "{text}");
    let lib = fs::read_to_string(dir.join("src/lib.rs")).unwrap();
    assert!(lib.contains("/// # References"), "{lib}");
    assert!(lib.contains("Smith 2001, Eq. 3"), "{lib}");
}

#[test]
fn new_function_without_entry_fails_and_is_named() {
    let Some(dir) = sample("no_entry") else {
        return;
    };
    put(&dir, "src/lib.rs", &format!("{LIB}\npub fn delta() {{}}\n"));
    must_fail(&dir, &["delta: no entry"]);
}

#[test]
fn incomplete_function_must_be_in_gap_list() {
    let Some(dir) = sample("not_listed") else {
        return;
    };
    put(&dir, "docs/missing-citations.txt", "");
    must_fail(&dir, &["gamma: it is not complete"]);
}

#[test]
fn gap_name_not_in_first_gaps_fails() {
    let Some(dir) = sample("grow") else { return };
    put(&dir, "docs/bibliography/first-gaps.txt", "");
    must_fail(&dir, &["gamma: the gap list may not grow"]);
}

#[test]
fn complete_function_in_gap_list_fails() {
    let Some(dir) = sample("complete_listed") else {
        return;
    };
    put(
        &dir,
        "docs/missing-citations.txt",
        "gamma\treason\nbeta\treason\n",
    );
    put(&dir, "docs/bibliography/first-gaps.txt", "gamma\nbeta\n");
    must_fail(&dir, &["beta: it is complete"]);
}

#[test]
fn unknown_function_name_fails() {
    let Some(dir) = sample("unknown_name") else {
        return;
    };
    put(
        &dir,
        "docs/bibliography/functions.toml",
        &format!("{FUNCS}\n[\"omega\"]\nkind = \"same-as\"\nof = \"alpha\"\n"),
    );
    must_fail(&dir, &["omega: no public function of this name"]);
}

#[test]
fn ref_to_unknown_work_fails() {
    let Some(dir) = sample("no_work") else { return };
    put(
        &dir,
        "docs/bibliography/functions.toml",
        &FUNCS.replace(
            "smith2001\", locator = \"Eq. 3",
            "jones1999\", locator = \"Eq. 3",
        ),
    );
    must_fail(&dir, &["beta: ref names the work 'jones1999'"]);
}

#[test]
fn via_without_key_and_direct_without_locator_fail() {
    let Some(dir) = sample("via") else { return };
    put(
        &dir,
        "docs/bibliography/functions.toml",
        &FUNCS.replace("read = \"direct\"", "read = \"via\""),
    );
    must_fail(&dir, &["beta: ref to smith2001 has read via but no `via`"]);
    put(
        &dir,
        "docs/bibliography/functions.toml",
        &FUNCS.replace("locator = \"Eq. 3\"", "locator = \"missing\""),
    );
    must_fail(
        &dir,
        &["beta: ref to smith2001 has read direct but no locator"],
    );
}

#[test]
fn missing_heading_fails() {
    let Some(dir) = sample("heading") else { return };
    put(
        &dir,
        "docs/methods/m.md",
        &METHODS.replace("## beta", "## other"),
    );
    must_fail(&dir, &["beta: heading #beta is not in docs/methods/m.md"]);
}

#[test]
fn changed_made_file_is_written_again() {
    let Some(dir) = sample("generated") else {
        return;
    };
    let bib = dir.join("docs/bibliography/works.bib");
    let text = fs::read_to_string(&bib).unwrap();
    fs::write(&bib, format!("{text}% edited by hand\n")).unwrap();
    let (ok, out) = run(&dir, "--check");
    assert!(ok, "the check does not compare works.bib:\n{out}");
    assert_eq!(
        fs::read_to_string(&bib).unwrap(),
        text,
        "the check writes works.bib again"
    );
}

#[test]
fn spec_citation_may_not_say_more_than_the_register() {
    let Some(dir) = sample("spec") else { return };
    put(
        &dir,
        "spec/functions/gamma.yaml",
        "name: gamma\ncitation: \"Smith 2001 Eq. 1; read: direct; work: smith2001\"\n",
    );
    must_fail(
        &dir,
        &["gamma: spec citation says read direct for smith2001; the register says none"],
    );
    put(
        &dir,
        "spec/functions/gamma.yaml",
        "name: gamma\ncitation: \"Smith 2001; read: none; work: nobody2000\"\n",
    );
    must_fail(&dir, &["gamma: spec citation names work nobody2000"]);
}

/// Given generated forms, when citations are scanned, then they inherit the plain source.
#[test]
fn generated_number_forms_use_the_plain_citation() {
    let Some(dir) = sample("number_forms") else {
        return;
    };
    put(
        &dir,
        "src/generated/forms.rs",
        "pub fn alpha_f32(x: f32) -> f32 { x }\npub fn alpha_ratio(x: i32) -> i32 { x }\n",
    );
    let (ok, text) = run(&dir, "--check");
    assert!(ok, "{text}");
    put(&dir, "src/manual.rs", "pub fn beta_ratio() {}\n");
    must_fail(&dir, &["beta_ratio: no entry"]);
}
