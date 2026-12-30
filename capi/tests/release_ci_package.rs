//! Feature: the release CI tests the crate package as a user gets it.
//! Given the shared workflow, when its three jobs are read, then each tests the unpacked package.
#![cfg(test)]

use std::fs;
use std::path::PathBuf;

fn workflow() -> String {
    let path =
        PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.github/workflows/platform-tests.yml");
    fs::read_to_string(path).expect("workflow file")
}

/// The text of one top-level job (from its name to the next job).
fn job(text: &str, name: &str) -> String {
    let marker = format!("\n  {name}:\n");
    let start = text.find(&marker).expect("job present");
    let rest = &text[start + marker.len()..];
    let end = rest
        .lines()
        .scan(0usize, |pos, l| {
            let at = *pos;
            *pos += l.len() + 1;
            Some((at, l))
        })
        .find(|(_, l)| l.starts_with("  ") && !l.starts_with("   ") && l.trim_end().ends_with(':'))
        .map_or(rest.len(), |(at, _)| at);
    rest[..end].to_string()
}

#[test]
fn each_job_tests_the_unpacked_package() {
    let text = workflow();
    for name in ["native", "musl", "emulated"] {
        let body = job(&text, name);
        assert!(
            body.contains("cargo package --no-verify --allow-dirty --locked"),
            "{name}: no package step"
        );
        assert!(
            body.contains("tar -xzf"),
            "{name}: the package is not unpacked"
        );
        assert!(
            body.contains("PATCH_CORE"),
            "{name}: no patch of the core crate"
        );
        assert!(
            body.contains("cargo test --release --config") || body.contains("cross test --release"),
            "{name}: no test in the unpacked folder"
        );
    }
}

#[test]
fn native_and_alpine_check_for_exactly_one_crate_file() {
    let text = workflow();
    for name in ["native", "musl", "emulated"] {
        assert!(
            job(&text, name).contains("expected exactly one .crate file"),
            "{name}"
        );
    }
}

#[test]
fn windows_path_goes_through_cygpath() {
    assert!(job(&workflow(), "native").contains("cygpath -u"));
}

#[test]
fn emulated_job_uses_the_cross_config() {
    let text = workflow();
    assert!(job(&text, "emulated").contains("CROSS_CONFIG"));
    let cross =
        fs::read_to_string(PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../.github/cross.toml"))
            .unwrap();
    for t in ["s390x-unknown-linux-gnu", "powerpc64le-unknown-linux-gnu"] {
        let after = cross.split(&format!("[target.{t}]")).nth(1).expect("table");
        assert!(
            after
                .lines()
                .skip(1)
                .take(1)
                .any(|l| l.trim() == "runner = \"native\""),
            "{t}"
        );
    }
}
