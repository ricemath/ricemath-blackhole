//! The guide `docs/guide/numbers-with-an-uncertainty.md`: the Rust example is the file
//! `examples/guide_numbers.rs` and each output block is the output of the code.

#[path = "../examples/guide_numbers.rs"]
mod guide;

const PAGE: &str = include_str!("../docs/guide/numbers-with-an-uncertainty.md");
const EXAMPLE: &str = include_str!("../examples/guide_numbers.rs");

/// The text blocks of the page, in order.
fn text_blocks() -> Vec<String> {
    let mut blocks = Vec::new();
    let mut current: Option<String> = None;
    let mut is_text = false;
    for line in PAGE.lines() {
        if let Some(block) = current.as_mut() {
            if line == "```" {
                if is_text {
                    blocks.push(core::mem::take(block));
                }
                current = None;
            } else {
                block.push_str(line);
                block.push('\n');
            }
        } else if line.starts_with("```") {
            is_text = line == "```text";
            current = Some(String::new());
        }
    }
    blocks
}

#[test]
fn rust_block_is_the_example_file() {
    let fence = format!("```rust\n{}```", EXAMPLE.trim_end().to_owned() + "\n");
    assert!(
        PAGE.contains(&fence),
        "the Rust block of the guide differs from examples/guide_numbers.rs"
    );
}

#[test]
fn output_blocks_are_the_output_of_the_code() {
    let full = guide::output().unwrap();
    let first_four = full.split_inclusive('\n').take(4).collect::<String>();
    let blocks = text_blocks();
    assert_eq!(blocks[0], full);
    // Python, R, Java and JavaScript print the same four lines.
    for block in &blocks[1..5] {
        assert_eq!(*block, first_four);
    }
    // The warning line of the section on warnings.
    let warning = full
        .lines()
        .find(|l| l.starts_with("near the limit"))
        .unwrap();
    assert_eq!(blocks[5].trim_end(), warning);
}

#[test]
fn a_changed_number_is_found() {
    let changed = PAGE.replacen("14766.250", "14766.251", 1);
    assert_ne!(changed, PAGE);
    assert!(!changed.contains(&format!("```text\n{}```", guide::output().unwrap())));
}
