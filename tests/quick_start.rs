//! The section Quick start of README.md: the program is `examples/quick_start.rs`
//! and the output block is its output. The README has the sections of a user page.

const PAGE: &str = include_str!("../README.md");
const EXAMPLE: &str = include_str!("../examples/quick_start.rs");

#[test]
fn quick_start_code_and_output_match() {
    let body = EXAMPLE.split_once("\n\n").unwrap().1;
    assert!(
        PAGE.contains(&format!("```rust\n{body}```")),
        "the Rust block differs from the example"
    );
    let radius = ricemath_blackhole::kerr::horizon_radius_rg(0.9).unwrap();
    let line = format!("horizon radius at spin 0.9: {radius:.4} rg\n");
    assert!(
        PAGE.contains(&format!("```text\n{line}```")),
        "the output block differs"
    );
}

#[test]
fn readme_has_the_user_sections_and_no_work_text() {
    assert!(PAGE.starts_with("# ricemath-blackhole\n"));
    for part in [
        "\n## Install",
        "\n## Quick start",
        "\n## Functions",
        "\n## Release notes",
    ] {
        assert!(PAGE.contains(part), "missing {part}");
    }
    for bad in ["in development", "PLAN.md", "factory"] {
        assert!(!PAGE.contains(bad), "work text: {bad}");
    }
}
