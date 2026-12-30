//! The pages say the Rust crate has two dependencies, `libm` and `ricemath-core`, and Cargo.toml agrees.

use std::fs;

const OLD_CLAIM: &str = "one dependency (`libm`)";
const OLD_CLAIM_LIB: &str = "has one dependency";

fn read(path: &str) -> String {
    match fs::read_to_string(path) {
        Ok(text) => text,
        Err(err) => panic!("cannot read {path}: {err}"),
    }
}

#[test]
fn no_page_line_says_libm_is_the_only_dependency() {
    for path in ["README.md", "src/lib.rs"] {
        let text = read(path);
        for (n, line) in text.lines().enumerate() {
            assert!(
                !line.contains(OLD_CLAIM) && !line.contains(OLD_CLAIM_LIB),
                "{path}:{} still says libm is the only dependency",
                n + 1
            );
        }
    }
}

#[test]
fn readme_and_lib_name_both_dependencies() {
    let readme = read("README.md");
    assert!(readme.contains("two dependencies: `libm` for elementary functions and"));
    assert!(readme.contains("`ricemath-core` for shared measured and uncertainty types"));
    let lib = read("src/lib.rs");
    assert!(lib.contains("has two dependencies: `libm` for elementary"));
    assert!(lib.contains("`ricemath-core` for shared measured and uncertainty types"));
}

#[test]
fn cargo_toml_has_the_two_dependencies() {
    // `cargo package` rewrites the table form, so accept both the inline and the table form.
    let cargo = read("Cargo.toml");
    let has_libm = cargo.contains("libm = {") || cargo.contains("[dependencies.libm]");
    let has_core = cargo.contains("package = \"ricemath-core\"") && cargo.contains("num_core");
    assert!(has_libm, "Cargo.toml has the libm dependency");
    assert!(
        has_core,
        "Cargo.toml has the ricemath-core dependency under the name num_core"
    );
}
