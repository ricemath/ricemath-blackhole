//! The self-test of `tools/gate_scope.py` (the steps that a review leaves out).

use std::path::Path;
use std::process::Command;

#[test]
fn gate_scope_self_test_passes() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools/gate_scope.py").is_file() {
        eprintln!("skipped: tools/gate_scope.py is not in this package");
        return;
    }
    let Ok(run) = Command::new("python3")
        .args(["-I", "tools/gate_scope.py", "--self-test"])
        .current_dir(root)
        .output()
    else {
        eprintln!("skipped: python3 is not available");
        return;
    };
    assert!(
        run.status.success(),
        "{}",
        String::from_utf8_lossy(&run.stdout)
    );
}

fn check_scope(assertions: &str) {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools/gate_scope.py").is_file() {
        return;
    }
    let script = format!(
        "import runpy\ng = runpy.run_path('tools/gate_scope.py')\n{}",
        assertions
    );
    let run = Command::new("python3")
        .args(["-I", "-c", &script])
        .current_dir(root)
        .output()
        .expect("python3 runs the repository gate scope checks");
    assert!(
        run.status.success(),
        "{}{}",
        String::from_utf8_lossy(&run.stdout),
        String::from_utf8_lossy(&run.stderr)
    );
}

#[test]
fn language_changes_keep_only_their_dependencies_and_repository_checks() {
    // Given one language, when review steps are selected, then unrelated bindings are omitted.
    check_scope(
        r#"
for lang, (_, folders, _) in g['LANGUAGES'].items():
    selected = g['kept']([folders[0] + 'example'])
    assert selected is not None and lang in selected
    short, omitted = g['shorten'](g['GATE'].read_text(), selected)
    assert not any(g['language'](title) in selected for title in omitted)
    assert 'Made files: core snapshot' in short
    assert 'Basics: files, versions, links, workflows' in short
    if lang == 'php':
        assert 'Perl CPAN archive' not in short
        assert 'NuGet: bundled' not in short
        assert 'WebAssembly: installed npm archive' not in short
assert g['kept'](['tools/gen_pywrap.py']) == {'python'}
assert g['kept'](['tools/php_test.sh']) == {'php'}
assert {'xll', 'excel', 'wasm'} <= g['kept'](['excel-xll/src/core.c'])
"#,
    );
}

#[test]
fn rust_tests_keep_core_steps_without_bindings() {
    // Given Rust tests, when review steps are selected, then Rust and repository checks run.
    check_scope(
        r#"
selected = g['kept'](['tests/gate_scope.rs'])
assert selected == {'rust'}, selected
short, omitted = g['shorten'](g['GATE'].read_text(), selected)
assert 'cargo clippy and cargo test' in short
assert 'cargo doc and build without default features' in short
assert 'PHP package tests' not in short
assert 'Perl CPAN archive' not in short
for name in ['src/lib.rs', 'capi/src/lib.rs', 'unknown.file']:
    assert g['kept']([name]) is None
    assert g['kept'](['php/example.php', name]) is None
"#,
    );
}

#[test]
fn language_support_files_have_an_owner() {
    // Given language support files, when classified, then only named language scopes apply.
    check_scope(
        r#"
for name in ['tools/gate.d/80-php.sh', 'tools/language_gaps/php.txt', 'tools/lint/php.toml']:
    assert g['kept']([name]) == {'php'}, name
assert g['kept'](['tools/gate.d/80-shared.sh']) is None
assert g['kept'](['tools/lint/ruff.toml']) is None
"#,
    );
}

#[test]
fn documentation_keeps_repository_checks_without_binding_tests() {
    // Given general documentation, when selected, then its repository checks remain.
    check_scope(
        r#"
for name in ['AGENTS.md', 'README.md', 'docs/pages/functions.md']:
    selected = g['kept']([name])
    assert selected == set(), (name, selected)
    short, omitted = g['shorten'](g['GATE'].read_text(), selected)
    assert 'Made files: pages' in short
    assert 'Function pages: in plain words' in short
    assert 'PHP package tests' not in short
assert g['kept'](['docs/php.md']) == {'php'}
assert g['kept'](['php/README.md', 'README.md']) == {'php'}
"#,
    );
}

#[test]
fn merge_without_review_base_keeps_the_whole_gate() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools/gate_scope.py").is_file() {
        return;
    }
    // Given no review base, when the selector runs, then status 3 requests the whole gate.
    let run = Command::new("python3")
        .args(["-I", "tools/gate_scope.py", "unused-output"])
        .env_remove("SKYBUILD_REVIEW_BASE")
        .current_dir(root)
        .output()
        .expect("python3 runs the gate selector");
    assert_eq!(run.status.code(), Some(3));
    assert!(run.stdout.is_empty());
}
