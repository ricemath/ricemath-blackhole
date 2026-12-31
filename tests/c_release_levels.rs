//! Given the matrix of c-release.yml, when the test reads it, then Windows on ARM and the levels
//! v3 and v4 are there and the baseline names are unchanged.

use std::fs;
use std::path::PathBuf;

fn workflow() -> String {
    let path = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join(".github/workflows/c-release.yml");
    fs::read_to_string(path).expect("c-release.yml")
}

/// The entries of the matrix: the lines of each `- target:` block.
fn entries(text: &str) -> Vec<Vec<String>> {
    let mut out: Vec<Vec<String>> = Vec::new();
    let mut inside = false;
    for line in text.lines() {
        if line.trim() == "include:" {
            inside = true;
            continue;
        }
        if inside && line.starts_with("    runs-on") {
            break;
        }
        if !inside {
            continue;
        }
        if line.trim_start().starts_with("- target:") {
            out.push(Vec::new());
        }
        if let Some(last) = out.last_mut() {
            last.push(line.trim_start_matches([' ', '-']).to_string());
        }
    }
    out
}

fn has(entry: &[String], line: &str) -> bool {
    entry.iter().any(|l| l == line)
}

#[test]
fn the_matrix_has_windows_arm_and_the_levels() {
    let all = entries(&workflow());
    assert_eq!(all.len(), 10, "six baseline entries and four level entries");
    let arm = all
        .iter()
        .find(|e| has(e, "target: aarch64-pc-windows-msvc"))
        .expect("Windows on ARM");
    for l in [
        "os: windows-11-arm",
        "shared: dll",
        "static: lib",
        "level: baseline",
    ] {
        assert!(has(arm, l), "ARM entry lacks {l}");
    }
    let baseline = all.iter().filter(|e| has(e, "level: baseline")).count();
    assert_eq!(baseline, 6);
    for target in ["x86_64-unknown-linux-gnu", "x86_64-pc-windows-msvc"] {
        for level in ["x86-64-v3", "x86-64-v4"] {
            let flags = format!("rustflags: -C target-cpu={level} -C target-feature=-fma");
            let n = all
                .iter()
                .filter(|e| {
                    has(e, &format!("target: {target}"))
                        && has(e, &format!("level: {level}"))
                        && has(e, &flags)
                })
                .count();
            assert_eq!(n, 1, "{target} {level}");
        }
    }
    assert!(!workflow().contains("target-cpu=native"));
    // A baseline entry has no flags.
    assert!(
        all.iter()
            .filter(|e| has(e, "level: baseline"))
            .all(|e| !e.iter().any(|l| l.starts_with("rustflags")))
    );
}

#[test]
fn the_baseline_names_are_unchanged_and_the_other_names_end_in_the_level() {
    let text = workflow();
    assert!(text.contains(r#"package="${LIB_CAPI_PACKAGE}-${version}-${TARGET}""#));
    assert!(text.contains(r#"package="${package}-${LEVEL}""#));
}

#[test]
fn the_release_job_counts_ten_archives_and_vsdevcmd_takes_the_target_architecture() {
    let text = workflow();
    assert!(text.contains(r#"test "${#archives[@]}" -eq 10"#));
    assert!(text.contains("-arch=$arch"));
    assert!(text.contains("'arm64'"));
    assert!(text.contains("python tools/cpu_level.py"));
}

#[test]
fn replay_checks_the_shared_library_against_a_baseline_build_before_packing() {
    let text = workflow();
    assert!(text.contains("tools/c_archive_replay.py"));
    assert!(text.contains("target/baseline"));
    assert!(text.contains("CAN_RUN"));
    assert!(text.contains("*.txt) continue"));
}
