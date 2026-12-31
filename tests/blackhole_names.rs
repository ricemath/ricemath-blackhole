//! The Go module name and the Ada package fields of the published names.
//!
//! The gate also runs the tests from the unpacked crate file, which has no `go/` or `ada/`
//! folder. In that case the test prints a message and passes.

use std::fs;
use std::path::Path;

fn read(root: &Path, path: &str) -> String {
    fs::read_to_string(root.join(path)).unwrap_or_else(|_| panic!("{path} is missing"))
}

#[test]
fn go_module_and_ada_fields_have_their_final_names() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("go").is_dir() || !root.join("ada").is_dir() {
        eprintln!("skipped: go/ or ada/ is not in this package");
        return;
    }

    let go_mod = read(root, "go/go.mod");
    assert_eq!(
        go_mod.lines().next(),
        Some("module ricemath.com/blackhole"),
        "first line of go/go.mod"
    );

    let doc = read(root, "go/doc.go");
    assert!(
        doc.contains("\npackage blackhole\n"),
        "go/doc.go must hold the package clause"
    );
    assert!(
        doc.contains("// Package blackhole calculates"),
        "go/doc.go must hold the package comment"
    );

    let alire = read(root, "ada/alire.toml");
    assert!(
        alire
            .lines()
            .any(|line| line == r#"authors = ["Kevin J. Rice"]"#),
        "ada/alire.toml must have the authors line"
    );
    assert!(
        alire
            .lines()
            .any(|line| line == r#"maintainers = ["Kevin J. Rice <info@ricemath.com>"]"#),
        "ada/alire.toml must have the maintainers line"
    );
}
