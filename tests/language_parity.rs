//! Gap lists must shrink independently so language tasks can merge.

use core::sync::atomic::{AtomicUsize, Ordering};
use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

const HEAD: &str =
    "# Functions of the C header that this language does not have yet. Write them; add no line.\n";
static NEXT: AtomicUsize = AtomicUsize::new(0);

struct Tree(PathBuf);

impl Tree {
    fn new() -> Self {
        let root = std::env::temp_dir().join(format!(
            "blackhole-language-parity-{}-{}",
            std::process::id(),
            NEXT.fetch_add(1, Ordering::Relaxed)
        ));
        fs::create_dir(&root).expect("create isolated test tree");
        let tree = Self(root);
        tree.write(
            "tools/check_language_functions.py",
            &fs::read_to_string(
                Path::new(env!("CARGO_MANIFEST_DIR")).join("tools/check_language_functions.py"),
            )
            .expect("read checker"),
        );
        tree.write(
            "capi/include/ricemath_blackhole.h",
            "int rm_blackhole_shared(void);\n",
        );
        tree.write("python/functions.py", "");
        tree.write("go/functions.go", "");
        tree
    }

    fn write(&self, name: &str, text: &str) {
        let path = self.0.join(name);
        fs::create_dir_all(path.parent().expect("parent folder")).expect("create folders");
        fs::write(path, text).expect("write test input");
    }

    fn read(&self, name: &str) -> Vec<u8> {
        fs::read(self.0.join(name)).expect("read test output")
    }

    fn run(&self, arguments: &[&str]) -> Output {
        Command::new("python3")
            .args(["-I", "tools/check_language_functions.py"])
            .args(arguments)
            .current_dir(&self.0)
            .output()
            .expect("run checker")
    }

    fn git(&self, arguments: &[&str]) {
        let out = Command::new("git")
            .args([
                "-c",
                "user.name=Gap test",
                "-c",
                "user.email=gap@example.invalid",
                "-c",
                "commit.gpgsign=false",
                "-c",
                "core.hooksPath=/dev/null",
            ])
            .args(arguments)
            .current_dir(&self.0)
            .output()
            .expect("run git in temporary tree");
        success(&out);
    }
}

impl Drop for Tree {
    fn drop(&mut self) {
        fs::remove_dir_all(&self.0).expect("remove only this test's temporary tree");
    }
}

fn success(out: &Output) {
    assert!(
        out.status.success(),
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
}

fn checkout_has_checker() -> bool {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("tools/check_language_functions.py")
        .is_file()
}

#[test]
fn gap_files_shrink_independently_and_never_add_lines() {
    // Given two languages missing the same C function, When initialized, Then each has its own file.
    if !checkout_has_checker() {
        return;
    }
    let tree = Tree::new();
    success(&tree.run(&["--write"]));
    let expected = format!("{HEAD}shared\n");
    assert_eq!(
        tree.read("tools/language_gaps/python.txt"),
        expected.as_bytes()
    );
    assert_eq!(tree.read("tools/language_gaps/go.txt"), expected.as_bytes());
    let go_before = tree.read("tools/language_gaps/go.txt");
    let go_modified = fs::metadata(tree.0.join("tools/language_gaps/go.txt"))
        .expect("metadata")
        .modified()
        .expect("modified time");
    // Given an implemented function, When checked and written, Then only its language file disappears.
    tree.write("python/functions.py", "def shared(): pass\n");
    let out = tree.run(&[]);
    assert!(!out.status.success());
    assert!(String::from_utf8_lossy(&out.stderr).contains("python: shared is there: run --write"));
    success(&tree.run(&["--write"]));
    assert!(!tree.0.join("tools/language_gaps/python.txt").exists());
    assert_eq!(tree.read("tools/language_gaps/go.txt"), go_before);
    assert_eq!(
        fs::metadata(tree.0.join("tools/language_gaps/go.txt"))
            .expect("metadata")
            .modified()
            .expect("modified time"),
        go_modified
    );
    // Given a deleted gap and a new missing function, When written, Then neither gets added.
    tree.write("python/functions.py", "");
    tree.write(
        "capi/include/ricemath_blackhole.h",
        "int rm_blackhole_shared(void);\nint rm_blackhole_new_gap(void);\n",
    );
    let out = tree.run(&["--write"]);
    assert!(!out.status.success());
    let error = String::from_utf8_lossy(&out.stderr);
    assert!(error.contains("python: shared is absent"));
    assert!(error.contains("go: new_gap is absent"));
    assert!(error.contains("python: new_gap is absent"));
    assert!(!tree.0.join("tools/language_gaps/python.txt").exists());
    assert_eq!(tree.read("tools/language_gaps/go.txt"), go_before);
}

#[test]
fn shrinking_nonempty_list_preserves_other_files() {
    // Given several gaps, When one is implemented, Then only its list is shortened and remains sorted.
    if !checkout_has_checker() {
        return;
    }
    let tree = Tree::new();
    tree.write(
        "capi/include/ricemath_blackhole.h",
        "int rm_blackhole_shared(void);\nint rm_blackhole_pending(void);\n",
    );
    success(&tree.run(&["--write"]));
    let expected = format!("{HEAD}pending\nshared\n");
    assert_eq!(
        tree.read("tools/language_gaps/python.txt"),
        expected.as_bytes()
    );
    let go_before = tree.read("tools/language_gaps/go.txt");
    tree.write("python/functions.py", "def shared(): pass\n");
    success(&tree.run(&["--write"]));
    let expected = format!("{HEAD}pending\n");
    assert_eq!(
        tree.read("tools/language_gaps/python.txt"),
        expected.as_bytes()
    );
    assert_eq!(tree.read("tools/language_gaps/go.txt"), go_before);
    // Given a newly absent function, When written, Then an existing list cannot grow either.
    tree.write("python/functions.py", "");
    let out = tree.run(&["--write"]);
    assert!(!out.status.success());
    assert!(String::from_utf8_lossy(&out.stderr).contains("python: shared is absent"));
    assert_eq!(
        tree.read("tools/language_gaps/python.txt"),
        expected.as_bytes()
    );
    assert_eq!(tree.read("tools/language_gaps/go.txt"), go_before);
}

#[test]
fn invalid_gap_files_and_legacy_list_are_errors() {
    // Given an invalid filename or the legacy list, When checking or writing, Then fail with guidance.
    if !checkout_has_checker() {
        return;
    }
    for bad in [
        "tools/language_gaps/unknown.txt",
        "tools/language_gaps/python.csv",
        "tools/language_gaps.txt",
    ] {
        let tree = Tree::new();
        success(&tree.run(&["--write"]));
        tree.write(bad, "shared\n");
        let before = tree.read("tools/language_gaps/python.txt");
        for mode in [vec![], vec!["--write"]] {
            let out = tree.run(&mode);
            assert!(!out.status.success(), "accepted {bad}");
            let error = String::from_utf8_lossy(&out.stderr);
            assert!(error.contains(bad), "{error}");
            if bad == "tools/language_gaps.txt" {
                assert!(error.contains("git rm tools/language_gaps.txt"));
                assert!(error.contains("python3 -I tools/check_language_functions.py --write"));
            }
            assert_eq!(tree.read("tools/language_gaps/python.txt"), before);
        }
    }
}

#[test]
fn independent_language_removals_merge_without_conflict() {
    // Given two branches implementing the same function in different languages, When merged, Then both lists vanish.
    if !checkout_has_checker() {
        return;
    }
    if Command::new("git").arg("--version").output().is_err() {
        eprintln!("skipped: git is absent");
        return;
    }
    let tree = Tree::new();
    success(&tree.run(&["--write"]));
    tree.git(&["init", "--initial-branch=seed"]);
    tree.git(&["add", "."]);
    tree.git(&["commit", "-m", "Initial gap lists"]);
    tree.git(&["checkout", "-b", "python"]);
    tree.write("python/functions.py", "def shared(): pass\n");
    success(&tree.run(&["--write"]));
    tree.git(&["add", "."]);
    tree.git(&["commit", "-m", "Implement Python function"]);
    tree.git(&["checkout", "-b", "go", "seed"]);
    tree.write("go/functions.go", "func shared() {}\n");
    success(&tree.run(&["--write"]));
    tree.git(&["add", "."]);
    tree.git(&["commit", "-m", "Implement Go function"]);
    tree.git(&["merge", "--no-edit", "python"]);
    success(&tree.run(&[]));
    assert!(!tree.0.join("tools/language_gaps/python.txt").exists());
    assert!(!tree.0.join("tools/language_gaps/go.txt").exists());
}

#[test]
fn language_checker_and_existing_self_test_pass() {
    if !checkout_has_checker() {
        return;
    }
    for args in [vec![], vec!["--self-test"]] {
        success(
            &Command::new("python3")
                .args(["-I", "tools/check_language_functions.py"])
                .args(args)
                .current_dir(env!("CARGO_MANIFEST_DIR"))
                .output()
                .expect("run repository language check"),
        );
    }
}
