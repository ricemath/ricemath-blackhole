//! The self-test of tools/gate_scope.py (the steps that a review leaves out).

use std::path::Path;
use std::process::Command;

#[test]
fn gate_scope_self_test_passes() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools/gate_scope.py").is_file() {
        eprintln!("skipped: tools/gate_scope.py is not in this package");
        return;
    }
    let run = match Command::new("python3")
        .args(["-I", "tools/gate_scope.py", "--self-test"])
        .current_dir(root)
        .output()
    {
        Ok(run) => run,
        Err(_) => {
            eprintln!("skipped: python3 is not available");
            return;
        }
    };
    assert!(
        run.status.success(),
        "{}",
        String::from_utf8_lossy(&run.stdout)
    );
}
