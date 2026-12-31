//! Given the npm workflow, manual runs only prepare and dry-run the package.
use std::{fs, path::PathBuf};

#[test]
fn manual_runs_cannot_publish_and_tags_require_a_checked_build() {
    let root = PathBuf::from(std::env::var("CARGO_MANIFEST_DIR").expect("cargo manifest directory"));
    if !root.join(".github").is_dir() {
        eprintln!("npm workflow check skipped: .github is absent from this package");
        return;
    }
    let text = fs::read_to_string(root.join(".github/workflows/npm.yml"))
        .expect("npm workflow must exist in the checkout");
    let (build, publish) = text.split_once("\n  publish:\n").expect("publish job");
    assert!(text.contains("tags: ['npm-v*']"));
    assert!(text.contains("workflow_dispatch:"));
    assert!(build.contains("if: github.event_name == 'workflow_dispatch'"));
    assert!(build.contains("npm publish --dry-run --access public"));
    assert!(!build.contains("id-token: write"));
    assert!(publish.contains("needs: build"));
    assert!(publish.contains("if: github.ref_type == 'tag' && startsWith(github.ref_name, 'npm-v')"));
    assert!(publish.contains("environment: npm"));
    assert!(publish.contains("id-token: write"));
    assert!(publish.contains("npm publish --provenance --access public"));
    assert!(!text.contains("secrets."));
    assert!(build.contains("npm-v${v}"));
    assert!(build.contains("node --test wasm/tests/package.mjs"));
    assert!(build.contains("node tools/wasm_replay.mjs"));
    assert_eq!(text.matches("id-token: write").count(), 1);
    for line in text.lines().filter(|line| line.contains("npm publish")) {
        assert!(line.contains("--dry-run") || publish.lines().any(|p| p == line));
    }
}
