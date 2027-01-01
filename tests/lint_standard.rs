//! Lint standard v1: `tools/lint/check_lints.py` passes on the repository and refuses an `#[allow]`.
#![cfg(not(target_arch = "wasm32"))]
use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Command, Output};

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn check(dir: &Path) -> Output {
    Command::new("python3")
        .arg("-I")
        .arg(dir.join("tools/lint/check_lints.py"))
        .output()
        .expect("python3 runs")
}

/// Given the repository, when the check runs, then it exits 0.
#[test]
fn check_passes_on_the_repository() {
    let out = check(&root());
    assert!(
        out.status.success(),
        "{}",
        String::from_utf8_lossy(&out.stderr)
    );
}

/// Given an `#[allow]` line in a file of src/, when the check runs, then it fails and names the file.
#[test]
fn check_refuses_an_allow_attribute() {
    let dir = std::env::temp_dir().join(format!("lint_standard_{}", std::process::id()));
    fs::create_dir_all(dir.join("tools/lint")).unwrap();
    fs::create_dir_all(dir.join("src")).unwrap();
    for name in ["Cargo.toml", "src/lib.rs", "tools/lint/check_lints.py"] {
        fs::copy(root().join(name), dir.join(name)).unwrap();
    }
    let base = Command::new("python3")
        .args(["-I", "tools/parts.py", "--show", "tools/lint/baseline.txt"])
        .current_dir(root())
        .output()
        .expect("python3 runs");
    fs::write(dir.join("tools/lint/baseline.txt"), base.stdout).unwrap();
    fs::write(
        dir.join("src/bad.rs"),
        format!("#[{}(dead_code)]\nfn f() {{}}\n", "allow"),
    )
    .unwrap();
    let out = check(&dir);
    let text = String::from_utf8_lossy(&out.stderr).into_owned();
    fs::remove_dir_all(&dir).unwrap();
    assert!(!out.status.success());
    assert!(text.contains("src/bad.rs"), "{text}");
}

/// Given the C replay tests, when their attributes are read, then only the unsafe C boundary is exempt.
#[test]
fn c_replays_only_exempt_the_unsafe_boundary() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    for name in ["batch_calls", "c_calls", "module_calls", "uncertain_calls"] {
        let text = fs::read_to_string(root.join(format!("capi/tests/{name}.rs")))
            .expect("the C replay test exists");
        assert!(
            !text.contains("clippy::"),
            "{name} still exempts a Clippy lint"
        );
        assert_eq!(text.matches("#![expect(").count(), 1, "{name}");
        assert!(text.contains("unsafe_code"), "{name}");
        assert!(text.contains("unsafe C exports"), "{name}");
    }
}

/// Given numeric modules, when exemptions are inspected, then only bit-preserving arithmetic is exempt.
#[test]
fn numeric_modules_only_exempt_separate_rounding() {
    for module in [
        "accretion",
        "binary",
        "gw",
        "orbit",
        "remnant",
        "subgrid",
        "tde",
    ] {
        let text = fs::read_to_string(root().join(format!("src/{module}.rs"))).unwrap();
        assert_eq!(text.matches("#![expect(").count(), 1, "{module}");
        assert!(text.contains("clippy::suboptimal_flops"), "{module}");
        assert!(text.contains("fused forms change the bits"), "{module}");
    }
}

/// Given cleared files, when inspected, then no lint exemption remains.
#[test]
fn cleared_files_have_no_lint_exemptions() {
    for file in [
        "src/kerr.rs",
        "src/settings.rs",
        "src/uncertain.rs",
        "src/winds.rs",
        "src/simd/x86_64.rs",
        "src/simd/aarch64.rs",
        "examples/guide_numbers.rs",
        "examples/guide_ratio.rs",
        "tests/accretion.rs",
        "tests/binary.rs",
        "tests/kerr.rs",
        "tests/orbit.rs",
        "tests/remnant.rs",
        "tests/tde.rs",
        "tests/winds.rs",
        "tests/tool_present/mod.rs",
    ] {
        let text = fs::read_to_string(root().join(file)).unwrap();
        assert!(
            !text.contains("#![expect(") && !text.contains("#[expect("),
            "{file}"
        );
    }
}
