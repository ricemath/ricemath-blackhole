//! Checks of the workflow files in `.github/workflows/`.
//! Feature: Every action has a full commit id; no workflow calls another library repository;
//! no retired runner is named; the names are those of this repository.

use std::fs;
use std::path::PathBuf;

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn workflows() -> Vec<(String, String)> {
    let dir = root().join(".github/workflows");
    let mut out: Vec<(String, String)> = fs::read_dir(&dir)
        .expect("workflow folder")
        .map(|e| e.unwrap().path())
        .filter(|p| p.extension().is_some_and(|x| x == "yml"))
        .map(|p| {
            (
                p.file_name().unwrap().to_string_lossy().into_owned(),
                fs::read_to_string(&p).unwrap(),
            )
        })
        .collect();
    out.sort();
    out
}

fn uses_values(text: &str) -> Vec<String> {
    text.lines()
        .filter_map(|l| {
            let t = l.trim_start().trim_start_matches("- ").trim_start();
            t.strip_prefix("uses:").map(|v| v.trim().to_string())
        })
        .collect()
}

#[test]
fn every_action_has_a_full_commit_id() {
    for (name, text) in workflows() {
        for u in uses_values(&text) {
            let target = u.split_whitespace().next().unwrap();
            if target.starts_with("./") {
                continue;
            }
            let (_, rev) = target
                .split_once('@')
                .unwrap_or_else(|| panic!("{name}: no @ in {u}"));
            assert!(
                rev.len() == 40 && rev.bytes().all(|b| b.is_ascii_hexdigit()),
                "{name}: not a full commit id: {u}"
            );
        }
    }
}

#[test]
fn local_workflow_calls_exist() {
    for (name, text) in workflows() {
        for u in uses_values(&text) {
            if let Some(rest) = u.strip_prefix("./") {
                assert!(root().join(rest).is_file(), "{name}: missing {u}");
            }
        }
    }
}

#[test]
fn no_workflow_of_another_repository_and_no_retired_runner() {
    for (name, text) in workflows() {
        assert!(
            !text.contains("uses: ricemath/"),
            "{name}: uses another repository"
        );
        for bad in ["macos-13", "macos-14"] {
            assert!(!text.contains(bad), "{name}: retired runner {bad}");
        }
    }
}

#[test]
fn names_are_those_of_this_repository() {
    let cargo = fs::read_to_string(root().join("Cargo.toml")).unwrap();
    let capi = fs::read_to_string(root().join("capi/Cargo.toml")).unwrap();
    let wasm = fs::read_to_string(root().join("wasm/Cargo.toml")).unwrap();
    let py = fs::read_to_string(root().join("python/pyproject.toml")).unwrap();
    for (text, name) in [
        (&cargo, "ricemath-blackhole"),
        (&capi, "ricemath-blackhole-capi"),
        (&wasm, "ricemath-blackhole-wasm"),
        (&py, "pyrmathblackhole"),
    ] {
        assert!(
            text.contains(&format!("name = \"{name}\"")),
            "{name} not declared"
        );
    }
    let all = workflows();
    let get = |f: &str| {
        &all.iter()
            .find(|(n, _)| n == f)
            .unwrap_or_else(|| panic!("{f}"))
            .1
    };
    let ci = get("release-ci.yml");
    for n in [
        "crate-name: ricemath-blackhole\n",
        "c-library-package: ricemath-blackhole-capi",
        "wasm-package: ricemath-blackhole-wasm",
    ] {
        assert!(ci.contains(n), "release-ci.yml lacks {n}");
    }
    let wh = get("wheels.yml");
    for n in [
        "package-kind: ctypes",
        "library-stem: ricemath_blackhole_capi",
        "c-library-package: ricemath-blackhole-capi",
        "c-library-dir: capi",
        "python-package: pyrmathblackhole",
        "test-command: python -m unittest discover -s python/tests",
    ] {
        assert!(wh.contains(n), "wheels.yml lacks {n}");
    }
    assert!(wh.contains("publish:"), "wheels.yml lacks the job publish");
    let nuget = get("nuget.yml");
    for n in [
        "LIB_CAPI_PACKAGE: ricemath-blackhole-capi",
        "LIB_CAPI_FILE: ricemath_blackhole_capi",
    ] {
        assert!(nuget.contains(n), "nuget.yml lacks {n}");
    }
    let cr = get("c-release.yml");
    for n in [
        "LIB_CAPI_PACKAGE: ricemath-blackhole-capi",
        "LIB_CAPI_FILE: ricemath_blackhole_capi",
        "LIB_HEADER: ricemath_blackhole.h",
    ] {
        assert!(cr.contains(n), "c-release.yml lacks {n}");
    }
    assert!(root().join("capi/include/ricemath_blackhole.h").is_file());
    let maven = get("maven.yml");
    for name in [
        "ricemath-blackhole-capi",
        "ricemath_blackhole_capi",
        "com.ricemath.blackhole.ReplayTest",
    ] {
        assert!(maven.contains(name), "maven.yml lacks {name}");
    }
    for (name, text) in &all {
        for other in ["roots", "beams", "knots"] {
            assert!(
                !text.contains(&format!("ricemath-{other}"))
                    && !text.contains(&format!("ricemath_{other}")),
                "{name}: name of {other}"
            );
        }
    }
}

#[test]
fn c_release_names_the_library_and_runs_it_outside_the_build_folder() {
    let cr = workflows()
        .into_iter()
        .find(|(name, _)| name == "c-release.yml")
        .expect("c-release.yml")
        .1;
    let pinned = fs::read_to_string(root().join("docs/sources/ci/c-release.yml")).unwrap();
    for line in [
        "Check the name of the staged shared library",
        "Run the staged library from a folder with no build folder",
        "@rpath/lib${LIB_CAPI_FILE}.dylib",
        "lib${LIB_CAPI_FILE}.so",
        "-Wl,-rpath,",
        "target/capi-smoke-relocated",
        "-arch x86_64",
        "target/moved-release-$TARGET",
    ] {
        assert!(cr.contains(line), "c-release.yml lacks {line}");
        assert!(pinned.contains(line), "pinned c-release.yml lacks {line}");
    }
}

#[test]
fn only_a_tag_publishes_an_archive() {
    let all = workflows();
    let cr = &all.iter().find(|(n, _)| n == "c-release.yml").unwrap().1;
    assert!(
        cr.contains("if: github.event_name == 'push' && (startsWith(github.ref, 'refs/tags/v')")
    );
    assert!(cr.contains("gh release upload"));
    for (name, text) in &all {
        if name != "c-release.yml" {
            assert!(!text.contains("gh release"), "{name}: publishes");
        }
    }
}

/// The lines of the job `gate` in the workflow `ci.yml`: from `  gate:` to the next job or the end.
fn gate_job_lines() -> Vec<String> {
    let text = fs::read_to_string(root().join(".github/workflows/ci.yml")).unwrap();
    let mut inside = false;
    let mut out = Vec::new();
    for line in text.lines() {
        if line == "  gate:" {
            inside = true;
            continue;
        }
        if inside && line.starts_with("  ") && !line.starts_with("   ") && line.ends_with(':') {
            break;
        }
        if inside {
            out.push(line.to_string());
        }
    }
    assert!(inside, "ci.yml has no job gate");
    out
}

#[test]
fn gate_job_runs_only_when_the_repository_is_public() {
    let lines = gate_job_lines();
    let conditions: Vec<&String> = lines.iter().filter(|l| l.contains("if:")).collect();
    assert_eq!(
        conditions.len(),
        1,
        "job gate must have exactly one condition: {conditions:?}"
    );
    assert_eq!(
        conditions[0].trim_end(),
        "    if: ${{ !github.event.repository.private }}",
        "job gate has a condition other than the public-repository one"
    );
    let runs_on = lines.iter().position(|l| l.starts_with("    runs-on:"));
    let cond = lines.iter().position(|l| l.starts_with("    if:"));
    assert!(
        cond < runs_on,
        "the condition must sit directly under gate:"
    );
}

#[test]
fn no_step_of_the_gate_job_hides_a_failure() {
    let lines = gate_job_lines();
    for l in &lines {
        let t = l.trim_start();
        assert!(
            !t.starts_with("continue-on-error"),
            "gate job hides a failure: {l}"
        );
        if l.starts_with("      ") {
            assert!(!t.starts_with("if:"), "gate job step has a condition: {l}");
        }
    }
}
