//! Given the C replay tests, when their attributes are read, then only the C boundary needs an exception.
use std::{fs, path::Path};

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
