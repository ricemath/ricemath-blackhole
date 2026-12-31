//! Given the npm workflow, manual runs only prepare and dry-run the package.
use std::{fs, io::Write as _, path::PathBuf};

#[test]
fn manual_runs_cannot_publish_and_tags_require_a_checked_build()
-> Result<(), Box<dyn core::error::Error>> {
    let root = PathBuf::from(std::env::var("CARGO_MANIFEST_DIR")?);
    if !root.join(".github").is_dir() {
        writeln!(
            std::io::stderr(),
            "npm workflow check skipped: .github is absent from this package"
        )?;
        return Ok(());
    }
    let text = fs::read_to_string(root.join(".github/workflows/npm.yml"))?;
    let (build, publish) = text
        .split_once("\n  publish:\n")
        .ok_or("publish job missing")?;
    assert!(text.contains("tags: ['npm-v*']"));
    assert!(text.contains("workflow_dispatch:"));
    assert!(build.contains(
        "      - name: manual run is a dry run\n        if: github.event_name == 'workflow_dispatch'\n        run: npm publish --dry-run --access public\n        working-directory: wasm/js"
    ));
    assert!(!build.contains("id-token: write"));
    assert!(publish.contains("needs: build"));
    assert!(
        publish.contains("if: github.event_name == 'push' && github.ref_type == 'tag' && startsWith(github.ref_name, 'npm-v')")
    );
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
    Ok(())
}
