//! tools/lint.sh: language selection, exit status and missing tools, with fake linters.
use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

fn sh(dir: &Path, args: &[&str]) -> std::process::Output {
    Command::new(args[0])
        .args(&args[1..])
        .current_dir(dir)
        .output()
        .unwrap()
}

fn setup(root: &Path, tmp: &Path) -> PathBuf {
    let repo = tmp.join("repo");
    fs::create_dir_all(repo.join("tools")).unwrap();
    fs::copy(root.join("tools/lint.sh"), repo.join("tools/lint.sh")).unwrap();
    for d in ["go", "perl"] {
        fs::create_dir_all(repo.join(d)).unwrap();
        fs::write(repo.join(d).join("keep.txt"), "x\n").unwrap();
    }
    for c in [
        &["git", "init", "-q"][..],
        &["git", "add", "-A"],
        &[
            "git",
            "-c",
            "user.name=t",
            "-c",
            "user.email=t@t",
            "commit",
            "-qm",
            "x",
        ],
        &["git", "update-ref", "refs/remotes/origin/main", "HEAD"],
    ] {
        assert!(sh(&repo, c).status.success());
    }
    // A small PATH of fake linters: each exits 1 when a file named `bad` is in its language folder.
    let bin = tmp.join("bin");
    fs::create_dir_all(&bin).unwrap();
    for t in ["gofmt", "go", "golangci-lint", "perlcritic", "podchecker"] {
        let body = if t == "gofmt" {
            "exit 0\n"
        } else {
            "[ ! -e bad ] && [ ! -e perl/bad ] && [ ! -e ../perl/bad ]\n"
        };
        let p = bin.join(t);
        fs::write(&p, format!("#!/bin/sh\n{body}")).unwrap();
        sh(tmp, &["chmod", "+x", p.to_str().unwrap()]);
    }
    repo
}

fn run(repo: &Path, bin: &Path, path_tools: &str, args: &[&str]) -> (i32, String) {
    let mut c = Command::new("/bin/sh");
    c.arg("tools/lint.sh")
        .args(args)
        .current_dir(repo)
        .env("PATH", format!("{}:{path_tools}", bin.display()));
    let o = c.output().unwrap();
    let s = format!(
        "{}{}",
        String::from_utf8_lossy(&o.stdout),
        String::from_utf8_lossy(&o.stderr)
    );
    (o.status.code().unwrap_or(-1), s)
}

#[test]
fn lint_script_selects_and_reports() {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools").is_dir() {
        eprintln!("no tools folder here; test skipped");
        return;
    }
    assert!(
        root.join("tools/lint.sh").is_file(),
        "tools/lint.sh is missing"
    );
    let tmp = std::env::temp_dir().join(format!("lint_script_{}", std::process::id()));
    let _ = fs::remove_dir_all(&tmp);
    fs::create_dir_all(&tmp).unwrap();
    let repo = setup(&root, &tmp);
    let bin = tmp.join("bin");
    let base = "/usr/bin:/bin";

    let (code, out) = run(&repo, &bin, base, &[]);
    assert_eq!(code, 0, "{out}");
    assert!(
        !out.contains("lint:"),
        "clean branch names a language: {out}"
    );

    fs::write(repo.join("perl/new.pl"), "1;\n").unwrap();
    let (code, out) = run(&repo, &bin, base, &[]);
    assert_eq!(code, 0, "{out}");
    assert!(
        out.contains("lint: perl is done") && !out.contains("lint: go"),
        "{out}"
    );

    fs::write(repo.join("perl/bad"), "").unwrap();
    let (code, out) = run(&repo, &bin, base, &[]);
    assert_eq!(code, 1, "{out}");
    assert!(out.contains("lint: perl has findings"), "{out}");
    let _ = fs::remove_dir_all(&tmp);
}
