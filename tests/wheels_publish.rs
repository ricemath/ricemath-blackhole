//! Checks of the `PyPI` publish job in `.github/workflows/wheels.yml` (text checks, no YAML parser).
use std::fs;
use std::path::PathBuf;

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn read(path: &str) -> String {
    fs::read_to_string(root().join(path)).unwrap_or_else(|e| panic!("{path}: {e}"))
}

/// The lines of the top-level job `name` in wheels.yml: from `  name:` to the next job or the end.
fn job(text: &str, name: &str) -> String {
    let header = format!("  {name}:");
    let mut inside = false;
    let mut out = Vec::new();
    for line in text.lines() {
        if line == header {
            inside = true;
            out.push(line);
            continue;
        }
        if inside && line.starts_with("  ") && !line.starts_with("   ") && line.ends_with(':') {
            break;
        }
        if inside {
            out.push(line);
        }
    }
    assert!(inside, "wheels.yml has no job {name}");
    out.join("\n")
}

#[test]
fn publish_job_needs_wheels_runs_only_on_py_tags_and_uses_pypi() {
    let text = read(".github/workflows/wheels.yml");
    assert!(
        text.contains("tags: ['py-v*']"),
        "push trigger is not py-v*"
    );
    assert!(
        text.contains("workflow_dispatch:"),
        "workflow_dispatch missing"
    );
    assert!(!text.contains("'v*'"), "old tag trigger v* still present");
    let publish = job(&text, "publish");
    assert!(
        publish.contains("needs: wheels\n"),
        "publish does not need wheels"
    );
    assert!(
        publish.contains("if: startsWith(github.ref, 'refs/tags/py-v')"),
        "publish condition wrong"
    );
    assert!(
        publish.contains("environment: pypi"),
        "publish lacks environment pypi"
    );
    assert!(
        publish.contains("pattern: wheels-*"),
        "artifact pattern wrong"
    );
}

#[test]
fn only_publish_has_id_token_write() {
    let text = read(".github/workflows/wheels.yml");
    assert_eq!(
        text.matches("id-token: write").count(),
        1,
        "id-token: write must appear once"
    );
    assert!(job(&text, "publish").contains("id-token: write"));
    assert!(!job(&text, "platform-wheels").contains("id-token"));
}

#[test]
fn every_uses_line_has_a_full_commit_hash() {
    let text = read(".github/workflows/wheels.yml");
    for line in text
        .lines()
        .filter(|l| l.trim_start().starts_with("- uses:") || l.trim_start().starts_with("uses:"))
    {
        let spec = line.split("uses:").nth(1).unwrap().trim();
        if spec.starts_with("./") {
            continue; // a local reusable workflow has no commit
        }
        let (_, rev) = spec
            .split_once('@')
            .unwrap_or_else(|| panic!("no @ in {line}"));
        let hash: String = rev.chars().take_while(char::is_ascii_hexdigit).collect();
        assert_eq!(hash.len(), 40, "not a full commit hash: {line}");
    }
}

#[test]
fn pyproject_has_urls_and_unchanged_version() {
    let text = read("python/pyproject.toml");
    assert!(text.contains("[project.urls]"));
    assert!(text.contains("Homepage = \"https://ricemath.com\""));
    assert!(text.contains("Repository = \"https://github.com/ricemath/ricemath-blackhole\""));
    assert!(text.contains("version = \"0.1.0\""));
}
