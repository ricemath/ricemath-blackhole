//! Checks of `.gitattributes`: LF line ends for text, untouched bytes for binary.
//! Feature: No shared platform workflow call without the packages;
//! Text files have LF line ends with Windows git settings; Binary files keep their bytes.

use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

mod tool_present;
use tool_present::tool_present;

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn git(dir: &Path, args: &[&str]) -> String {
    let out = Command::new("git")
        .current_dir(dir)
        .args(args)
        .output()
        .expect("git runs");
    assert!(
        out.status.success(),
        "git {args:?}: {}",
        String::from_utf8_lossy(&out.stderr)
    );
    String::from_utf8_lossy(&out.stdout).into_owned()
}

fn temp_repo(name: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!("gitattributes-{name}-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    git(&dir, &["init", "-q"]);
    for (k, v) in [
        ("user.name", "t"),
        ("user.email", "t@example.com"),
        ("commit.gpgsign", "false"),
    ] {
        git(&dir, &["config", k, v]);
    }
    fs::copy(root().join(".gitattributes"), dir.join(".gitattributes")).unwrap();
    dir
}

#[test]
fn no_shared_platform_workflow_call_without_the_packages() {
    for entry in fs::read_dir(root().join(".github/workflows")).unwrap() {
        let path = entry.unwrap().path();
        let text = fs::read_to_string(&path).unwrap();
        // D214: a call of the own copy (./.github/workflows/...) is allowed; a call of another repository is not.
        for name in ["platform-tests.yml", "platform-wheels.yml"] {
            for line in text
                .lines()
                .filter(|l| l.contains(name) && l.contains("uses:"))
            {
                assert!(
                    line.contains("uses: ./.github/workflows/"),
                    "{}",
                    path.display()
                );
            }
        }
    }
}

#[test]
fn text_files_have_lf_line_ends_with_windows_git_settings() {
    if !tool_present("git", "--version") {
        return;
    }
    let dir = temp_repo("text");
    git(&dir, &["config", "core.autocrlf", "true"]);
    git(&dir, &["config", "core.eol", "crlf"]);
    fs::write(dir.join("a.txt"), b"one\ntwo\n").unwrap();
    git(&dir, &["add", "."]);
    git(&dir, &["commit", "-q", "-m", "x"]);
    fs::remove_file(dir.join("a.txt")).unwrap();
    git(&dir, &["checkout", "--", "a.txt"]);
    let bytes = fs::read(dir.join("a.txt")).unwrap();
    let _ = fs::remove_dir_all(&dir);
    assert_eq!(bytes, b"one\ntwo\n");
}

#[test]
fn binary_files_keep_their_bytes() {
    if !tool_present("git", "--version") {
        return;
    }
    let dir = temp_repo("binary");
    git(&dir, &["config", "core.autocrlf", "true"]);
    let text = fs::read_to_string(root().join(".gitattributes")).unwrap();
    let mut seen = 0;
    for line in text.lines() {
        let mut parts = line.split_whitespace();
        let (Some(pattern), Some("binary")) = (parts.next(), parts.next()) else {
            continue;
        };
        let name = format!("sample{}", pattern.trim_start_matches('*'));
        let want: &[u8] = b"a\r\nb\r\n\x00\n";
        fs::write(dir.join(&name), want).unwrap();
        let attrs = git(&dir, &["check-attr", "binary", "text", "--", &name]);
        assert!(attrs.contains("binary: set"), "{attrs}");
        assert!(attrs.contains("text: unset"), "{attrs}");
        git(&dir, &["add", &name]);
        git(&dir, &["commit", "-q", "-m", &name]);
        fs::remove_file(dir.join(&name)).unwrap();
        git(&dir, &["checkout", "--", &name]);
        assert_eq!(fs::read(dir.join(&name)).unwrap(), want, "{name}");
        seen += 1;
    }
    let _ = fs::remove_dir_all(&dir);
    assert!(seen > 0);
}
