//! Exact integer inputs and the tool that writes the `_f32` and `_ratio` forms.

#[path = "tool_present/mod.rs"]
mod tool_present;

use ricemath_blackhole::{ExactNumber, Fraction};
use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

#[test]
fn go_forms_stay_current_when_the_c_header_has_number_forms() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let generator = root.join("tools/gen_go_forms.py");
    if !generator.is_file() {
        return;
    }
    if !tool_present::tool_present("python3", "--version")
        || !tool_present::tool_present("gofmt", "-h")
    {
        return;
    }
    let run = Command::new("python3")
        .arg("-I")
        .arg(generator)
        .arg("--check")
        .output()
        .expect("the Go forms generator can run");
    assert!(
        run.status.success(),
        "{}",
        String::from_utf8_lossy(&run.stderr)
    );
    let source = fs::read_to_string(root.join("go/forms_gen.go"))
        .expect("generated Go forms can be read");
    assert!(source.contains("func PeakFallbackEddingtonRatio("));
    assert!(source.contains("func PeakFallbackEddingtonRatioU("));
    assert!(source.contains("func PeakFallbackEddingtonRatioPropagate("));
    assert!(!source.contains("func GravitationalRadiusF32("));
    assert!(!source.contains("func GravitationalRadiusRatio("));
    assert!(!source.contains("func GravitationalRadiusI64("));
}

#[test]
fn an_integer_that_f64_cannot_hold_is_refused() {
    let limit = 9_007_199_254_740_992_i64;
    assert_eq!(limit.to_f64(), Some(9_007_199_254_740_992.0));
    assert_eq!(9_007_199_254_740_993_i64.to_f64(), None);
    assert_eq!(u64::MAX.to_f64(), None);
    assert_eq!(i32::MIN.to_f64(), Some(-2_147_483_648.0));
    assert_eq!(7_u32.to_f64(), Some(7.0));
    assert_eq!(
        (1, 3).to_f64(),
        Fraction::new(1, 3).and_then(Fraction::to_float)
    );
    assert_eq!((1, 0).to_f64(), None);
}

fn tool(root: &Path, args: &[&str]) -> (bool, String) {
    let path = root.join("tools/gen_number_forms.py");
    let run = Command::new("python3")
        .arg("-I")
        .arg(path)
        .args(args)
        .output()
        .expect("python3 is available when the tool folder is present");
    let text = [run.stdout, run.stderr].concat();
    (
        run.status.success(),
        String::from_utf8(text).expect("tool output is UTF-8"),
    )
}

#[test]
fn the_check_finds_a_new_function_and_an_open_cell() {
    let here = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !here.join("tools").is_dir() {
        eprintln!("SKIP: packaged crate has no tools folder");
        return;
    }
    if !tool_present::tool_present("python3", "--version") {
        return;
    }
    let root = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join("number-forms");
    fs::create_dir_all(root.join("src")).expect("temporary src folder can be created");
    fs::create_dir_all(root.join("tools")).expect("temporary tools folder can be created");
    fs::copy(
        here.join("tools/gen_number_forms.py"),
        root.join("tools/gen_number_forms.py"),
    )
    .expect("generator can be copied");
    let source = root.join("src/a.rs");
    let one =
        "/// `half(1.0)`\npub fn half(x: f64) -> Result<f64, Error> {}\n\npub fn half_u() {}\n";
    fs::write(&source, one).expect("temporary source can be written");
    assert!(tool(&root, &["--write", "a"]).0);
    assert_eq!(
        tool(&root, &["--check"]),
        (
            true,
            "number forms: ok, 1 modules; without a list: none\n".into()
        )
    );
    let text = fs::read_to_string(&source).expect("temporary source can be read");
    fs::write(
        &source,
        format!("{text}\npub fn twice(x: f64) -> f64 {{}}\n"),
    )
    .expect("new function can be written");
    let (ok, message) = tool(&root, &["--check"]);
    assert!(!ok && message.contains("a.tsv: is old"), "{message}");
    assert!(tool(&root, &["--write", "a"]).0);
    let (ok, message) = tool(&root, &["--check"]);
    assert!(
        !ok && message.contains("twice: replace the `?`"),
        "{message}"
    );
}
