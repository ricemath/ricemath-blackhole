//! The user page ada/README.md and the places that name the Ada library.
mod tool_present;
use std::fs;
use tool_present::tool_present;

fn read(path: &str) -> String {
    fs::read_to_string(format!("{}/{path}", env!("CARGO_MANIFEST_DIR"))).expect(path)
}

/// The text of a joined file, from `tools/parts.py`, also when `--write` never ran.
fn shown(name: &str) -> String {
    let out = std::process::Command::new("python3")
        .args(["-I", "tools/parts.py", "--show", name])
        .current_dir(env!("CARGO_MANIFEST_DIR"))
        .output()
        .expect("python3 runs");
    assert!(out.status.success(), "parts.py --show {name} fails");
    String::from_utf8_lossy(&out.stdout).into_owned()
}

fn has_word(text: &str, word: &str) -> bool {
    let w = |c: char| c.is_ascii_alphanumeric() || c == '_';
    text.match_indices(word).any(|(i, _)| {
        !text[..i].chars().next_back().is_some_and(w)
            && !text[i + word.len()..].chars().next().is_some_and(w)
    })
}

#[test]
fn page_has_mark_and_sections() {
    let page = read("ada/README.md");
    assert!(page.starts_with("<!-- user-page -->"));
    for h in [
        "## Install",
        "## Example",
        "## Errors",
        "## Uncertainty",
        "## Settings",
        "## Functions",
        "## Release notes",
    ] {
        assert!(page.contains(h), "missing section {h}");
    }
}

#[test]
fn page_has_no_registry_and_no_repository_work_text() {
    let page = read("ada/README.md").to_lowercase();
    for w in [
        "registry",
        "crates.io",
        "not written yet",
        "todo",
        "foundation",
        "milestone",
    ] {
        assert!(!page.contains(w), "page contains {w}");
    }
}

#[test]
fn other_languages_name_ada() {
    for f in [
        "README.md",
        "python/README.md",
        "r/README.md",
        "wasm/js/README.md",
        "docs/python.md",
        "docs/r.md",
        "docs/wasm.md",
        "docs/c-api.md",
        "docs/pages/functions.md",
        "docs/pages/settings.md",
        "docs/pages/calibrations.md",
    ] {
        assert!(read(f).contains("Ada"), "{f} does not name Ada");
    }
}

#[test]
fn changelog_has_the_ada_page_line() {
    assert!(shown("CHANGELOG.md").contains("user page `ada/README.md`"));
}

#[test]
fn each_header_function_is_listed_or_has_a_reason() {
    let header = read("capi/include/ricemath_blackhole.h");
    let page = read("ada/README.md").to_lowercase();
    let mut count = 0;
    for part in header.split("rm_blackhole_").skip(1) {
        let name: String = part
            .chars()
            .take_while(|c| c.is_ascii_alphanumeric() || *c == '_')
            .collect();
        if !part[name.len()..].starts_with('(') {
            continue;
        }
        count += 1;
        let listed = page.contains(&format!("- `{name}`:")) || has_word(&page, &name);
        assert!(listed, "{name} is not on the Ada page");
    }
    assert!(count > 100);
}

/// Run the offline build with tools that expose whether it reaches the `AUnit` runner.
#[cfg(unix)]
fn offline_build_status(build_fails: bool) -> std::process::Output {
    use std::os::unix::fs::PermissionsExt;
    let root =
        std::env::temp_dir().join(format!("ada_offline_{}_{build_fails}", std::process::id()));
    fs::create_dir_all(root.join("ada/tests/bin")).unwrap();
    fs::create_dir_all(root.join("tools")).unwrap();
    fs::write(root.join("ada/gate.sh"), read("ada/gate.sh")).unwrap();
    let builder = if build_fails {
        "#!/bin/sh\nexit 19\n"
    } else {
        "#!/bin/sh\nprintf '%s\\n' \"$*\"\n"
    };
    for (name, script) in [
        ("tools/gnat", "#!/bin/sh\nexit 0\n"),
        (
            "tools/alr",
            "#!/bin/sh\necho unexpected-alire-resolution\nexit 23\n",
        ),
        ("tools/gprbuild", builder),
        (
            "ada/tests/bin/run_tests",
            "#!/bin/sh\necho aunit-runner-reached\nexit 17\n",
        ),
    ] {
        let path = root.join(name);
        fs::write(&path, script).unwrap();
        fs::set_permissions(&path, fs::Permissions::from_mode(0o755)).unwrap();
    }
    let out = std::process::Command::new("/bin/sh")
        .arg(root.join("ada/gate.sh"))
        .env(
            "PATH",
            format!("{}:/usr/bin:/bin", root.join("tools").display()),
        )
        .output()
        .unwrap();
    fs::remove_dir_all(root).unwrap();
    out
}

#[cfg(unix)]
#[test]
fn offline_build_runs_aunit_and_propagates_its_failure() {
    let out = offline_build_status(false);
    let text = String::from_utf8_lossy(&out.stdout);
    assert_eq!(out.status.code(), Some(17), "{out:?}");
    assert!(text.contains("ricemath_blackhole.gpr"), "{text}");
    assert!(
        text.contains("tests/ricemath_blackhole_tests.gpr"),
        "{text}"
    );
    assert!(text.contains("aunit-runner-reached"), "{text}");
    assert!(!text.contains("unexpected-alire-resolution"), "{text}");
}

#[cfg(unix)]
#[test]
fn offline_build_stops_on_compiler_failure() {
    let out = offline_build_status(true);
    assert_eq!(out.status.code(), Some(19), "{out:?}");
    assert!(!String::from_utf8_lossy(&out.stdout).contains("aunit-runner-reached"));
}

#[test]
fn installed_aunit_replays_reference_cases() {
    if !tool_present("gprbuild", "--version") {
        return;
    }
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("ada");
    let build = std::process::Command::new("nice")
        .args([
            "-n",
            "10",
            "gprbuild",
            "-q",
            "-p",
            "-j2",
            "-P",
            "tests/ricemath_blackhole_tests.gpr",
        ])
        .current_dir(&root)
        .output()
        .unwrap();
    assert!(build.status.success(), "{build:?}");
    let replay = std::process::Command::new(root.join("tests/bin/run_tests"))
        .current_dir(root)
        .output()
        .unwrap();
    assert!(replay.status.success(), "{replay:?}");
}
