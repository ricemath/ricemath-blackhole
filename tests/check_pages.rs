//! `tools/check_pages.py`: it passes on the repository, and it fails and names a page
//! that has no footer.

mod tool_present;
use std::path::Path;
use std::process::Command;
use tool_present::tool_present;

fn run(root: &Path) -> (bool, String) {
    let out = Command::new("python3")
        .arg("-I")
        .arg(root.join("tools/check_pages.py"))
        .output()
        .unwrap();
    let text = format!(
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
    (out.status.success(), text)
}

#[test]
fn repository_pages_pass() {
    if !tool_present("python3", "--version") {
        return;
    }
    let (ok, text) = run(Path::new(env!("CARGO_MANIFEST_DIR")));
    assert!(ok, "{text}");
    assert!(text.contains("user pages: ok"), "{text}");
}

#[test]
fn page_without_footer_fails_and_is_named() {
    if !tool_present("python3", "--version") {
        return;
    }
    let root = std::env::temp_dir().join(format!("check_pages_{}", std::process::id()));
    std::fs::create_dir_all(root.join("tools")).unwrap();
    std::fs::create_dir_all(root.join("docs/pages")).unwrap();
    let manifest = Path::new(env!("CARGO_MANIFEST_DIR"));
    std::fs::copy(
        manifest.join("tools/check_pages.py"),
        root.join("tools/check_pages.py"),
    )
    .unwrap();
    let footer = "justanyone.com LICENSE-MIT LICENSE-APACHE <!-- user-page -->\n";
    let good = format!("# T\n\n**Languages:** x\n\n## Release notes\n\n{footer}");
    std::fs::write(
        root.join("README.md"),
        "# T\n\n**Languages:** x\n\n## Release notes\n",
    )
    .unwrap();
    std::fs::write(root.join("docs/pages/functions.md"), &good).unwrap();
    std::fs::write(root.join("docs/pages/under-construction.md"), &good).unwrap();
    let (ok, text) = run(&root);
    std::fs::remove_dir_all(&root).unwrap();
    assert!(!ok, "the check passed for a page without the footer");
    assert!(
        text.contains("README.md: missing: justanyone.com"),
        "{text}"
    );
    assert!(!text.contains("functions.md: missing"), "{text}");
}

#[test]
fn check_pages_self_test_runs() {
    let manifest = Path::new(env!("CARGO_MANIFEST_DIR"));
    let out = Command::new("python3")
        .arg("-I")
        .arg(manifest.join("tools/check_pages.py"))
        .arg("--self-test")
        .output()
        .unwrap();
    assert!(out.status.success(), "{out:?}");
}

#[test]
fn perl_and_excel_pages_require_each_shared_page_part() {
    let root = std::env::temp_dir().join(format!("page_parts_{}", std::process::id()));
    let manifest = Path::new(env!("CARGO_MANIFEST_DIR"));
    for folder in ["tools", "docs/pages", "perl", "excel"] {
        std::fs::create_dir_all(root.join(folder)).unwrap();
    }
    std::fs::copy(
        manifest.join("tools/check_pages.py"),
        root.join("tools/check_pages.py"),
    )
    .unwrap();
    let good = std::fs::read_to_string(manifest.join("README.md")).unwrap();
    for name in [
        "README.md",
        "docs/pages/functions.md",
        "docs/pages/under-construction.md",
        "docs/pages/examples.md",
        "docs/perl.md",
        "docs/excel.md",
    ] {
        std::fs::write(root.join(name), &good).unwrap();
    }
    let (ok, text) = run(&root);
    assert!(ok, "{text}");
    for page in ["docs/perl.md", "docs/excel.md"] {
        for part in [
            "<!-- user-page -->",
            "**Languages:**",
            "justanyone.com",
            "LICENSE-MIT",
            "LICENSE-APACHE",
        ] {
            std::fs::write(root.join(page), good.replace(part, "")).unwrap();
            let (ok, text) = run(&root);
            assert!(!ok, "{page} passed without {part}");
            assert!(text.contains(&format!("{page}: missing: {part}")), "{text}");
            std::fs::write(root.join(page), &good).unwrap();
        }
    }
    std::fs::remove_dir_all(root).unwrap();
}
