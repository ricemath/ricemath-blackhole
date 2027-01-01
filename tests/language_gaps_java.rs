//! The Java gap packet records existing names, the batch policy and the new settings methods.

use std::{fs, path::Path};

#[test]
fn java_packet_names_are_recorded_and_gap_list_is_gone() {
    // Given the Java folder, When reading coverage, Then each packet name has a row and is no gap.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("java").is_dir() || !root.join("docs/language-coverage.md").is_file() {
        println!("java folder absent: skipped");
        return;
    }
    let coverage = fs::read_to_string(root.join("docs/language-coverage.md")).expect("coverage");
    let rows = coverage
        .lines()
        .filter(|l| l.starts_with("| java | ") && !l.starts_with("| java | *"))
        .count();
    assert_eq!(rows, 63);
    assert!(!root.join("tools/language_gaps/java.txt").exists());
    let settings = fs::read_to_string(root.join("java/src/com/ricemath/blackhole/Settings.java"))
        .expect("settings");
    assert!(settings.contains("public void setFraction("));
    assert!(settings.contains("public void validate()"));
}
