//! The public function explanations stay short and the coverage check detects faults.

use std::path::Path;
use std::process::Command;

#[test]
fn plain_words_page_has_short_distinct_explanations() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let page = std::fs::read_to_string(root.join("docs/pages/plain-words/part-1.md"))
        .expect("the first plain words page must exist");
    let mut names = std::collections::BTreeSet::new();
    let mut paragraphs = std::collections::BTreeSet::new();
    for section in page.split("\n### ").skip(1) {
        let (name, body) = section.split_once('\n').expect("a section has a body");
        assert!(names.insert(name), "repeated heading: {name}");
        let text = body.trim().strip_prefix("**In plain words:** ")
            .expect("each section labels its explanation");
        assert!(!text.contains('\n'), "one paragraph: {name}");
        assert!(text.split_whitespace().count() <= 45, "too many words: {name}");
        assert!((2..=3).contains(&text.matches('.').count()), "short sentences: {name}");
        assert!(["Tells ", "Gives ", "Finds ", "Counts ", "Answers ", "Sets ", "Applies ", "Builds "].iter()
            .any(|verb| text.starts_with(verb)), "start with a verb: {name}");
        assert!(!text.chars().any(|c| c.is_ascii_digit() || "`_=<>/".contains(c)), "plain words: {name}");
        assert!(!text.to_lowercase().contains("compliant"), "plain language: {name}");
        assert!(paragraphs.insert(text), "duplicate explanation: {name}");
    }
    assert!(names.len() >= 48, "cover every function named in the first part");
}

#[test]
fn plain_words_checker_self_tests_and_repository_pass() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let output = Command::new("python3").args(["-I", "tools/check_plain_words.py"])
        .current_dir(root).output().expect("run the plain words checker");
    assert!(output.status.success(), "{}", String::from_utf8_lossy(&output.stderr));
    assert!(String::from_utf8_lossy(&output.stdout).contains("check_plain_words: ok,"));
}
