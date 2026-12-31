//! The page `docs/pages/examples.md`: each Rust block is an example file and each output block is
//! the output of that example.

#[path = "../examples/daily_chirp_mass.rs"]
mod chirp;
#[path = "../examples/daily_inner_orbit.rs"]
mod orbit;
#[path = "../examples/daily_ring_size.rs"]
mod ring;

const PAGE: &str = include_str!("../docs/pages/examples.md");

/// The blocks of one kind (`rust` or `text`) of the page, in order.
fn blocks(kind: &str) -> Vec<String> {
    let mut found = Vec::new();
    let mut current: Option<String> = None;
    let mut wanted = false;
    for line in PAGE.lines() {
        if let Some(block) = current.as_mut() {
            if line == "```" {
                if wanted {
                    found.push(core::mem::take(block));
                }
                current = None;
            } else {
                block.push_str(line);
                block.push('\n');
            }
        } else if let Some(tag) = line.strip_prefix("```") {
            wanted = tag == kind;
            current = Some(String::new());
        }
    }
    found
}

#[test]
fn page_has_three_examples_with_the_example_files() {
    let rust = blocks("rust");
    assert_eq!(rust.len(), 3);
    assert_eq!(rust[0], include_str!("../examples/daily_ring_size.rs"));
    assert_eq!(rust[1], include_str!("../examples/daily_inner_orbit.rs"));
    assert_eq!(rust[2], include_str!("../examples/daily_chirp_mass.rs"));
}

#[test]
fn output_blocks_are_the_output_of_the_examples() {
    let text = blocks("text");
    assert_eq!(
        text,
        [
            ring::output().unwrap(),
            orbit::output().unwrap(),
            chirp::output().unwrap()
        ]
    );
}

#[test]
fn a_changed_number_is_found() {
    let changed = PAGE.replacen("728.5 Hz", "728.6 Hz", 1);
    assert_ne!(changed, PAGE);
    assert!(!changed.contains(&orbit::output().unwrap()));
}
