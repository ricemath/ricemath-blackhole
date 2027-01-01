//! The worked example of the ratio section of `docs/guide/numbers-with-an-uncertainty.md`:
//! the file `examples/guide_ratio.rs` prints the block of the page.

#[path = "../examples/guide_ratio.rs"]
mod guide_ratio;

const PAGE: &str = include_str!("../docs/guide/numbers-with-an-uncertainty.md");

/// The text of the first `text` block after the heading of the ratio section.
fn ratio_block() -> String {
    let after = PAGE
        .split("## Two measured numbers: their ratio")
        .nth(1)
        .expect("the ratio section exists");
    let start = after.find("```text\n").expect("a text block") + "```text\n".len();
    let rest = &after[start..];
    let end = rest.find("```").expect("the block closes");
    rest[..end].to_owned()
}

#[test]
fn ratio_block_is_the_output_of_the_example() {
    assert_eq!(ratio_block(), guide_ratio::ratio_output().unwrap());
}

#[test]
fn a_changed_number_is_found() {
    let changed = ratio_block().replacen("1.667", "1.668", 1);
    assert_ne!(changed, guide_ratio::ratio_output().unwrap());
}
