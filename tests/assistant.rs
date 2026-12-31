//! The assistant catalog is installed as package data without changing its bytes.
use std::{fs, path::Path};

#[test]
fn assistant_catalog_is_declared_and_matches_package_copy() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    // Repository documentation is deliberately outside the published Rust crate.
    if !root.join("python/pyproject.toml").is_file() {
        return;
    }
    let packaging =
        fs::read_to_string(root.join("python/pyproject.toml")).expect("packaging metadata");
    assert!(packaging.contains("\"assistant.json\""));
    let documented =
        fs::read(root.join("docs/assistant/functions.json")).expect("assistant catalog");
    let packaged = fs::read(root.join("python/pyrmathblackhole/assistant.json"))
        .expect("installed assistant catalog");
    assert_eq!(documented, packaged);
}
