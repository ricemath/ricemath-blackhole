//! Repository checks for the self-contained Java distribution.

use core::error::Error;
use std::fs;
use std::io::Write;
use std::path::PathBuf;
use std::process::Command;

#[test]
fn java_jar_has_metadata_loader_and_offline_replay() -> Result<(), Box<dyn Error>> {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join("java").is_dir() {
        writeln!(
            std::io::stderr(),
            "SKIP: Java folder is absent from the crate archive"
        )?;
        return Ok(());
    }
    let pom = fs::read_to_string(root.join("java/pom.xml"))?;
    for text in [
        "<artifactId>ricemath-blackhole</artifactId>",
        "maven-source-plugin",
        "maven-javadoc-plugin",
    ] {
        assert!(pom.contains(text), "POM lacks {text}");
    }
    let loader =
        fs::read_to_string(root.join("java/src/com/ricemath/blackhole/NativeLibrary.java"))?;
    for text in [
        "ricemath.blackhole.lib",
        "RICEMATH_BLACKHOLE_LIB",
        "getResourceAsStream",
        "createTempDirectory",
    ] {
        assert!(loader.contains(text), "loader lacks {text}");
    }
    let gate = fs::read_to_string(root.join("tools/java_jar_test.sh"))?;
    assert!(gate.contains("jar --create"));
    assert!(gate.contains("env -u RICEMATH_BLACKHOLE_LIB"));
    Ok(())
}

#[test]
fn maven_workflow_replays_all_five_platforms_before_publishing() -> Result<(), Box<dyn Error>> {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join(".github").is_dir() {
        writeln!(
            std::io::stderr(),
            "SKIP: workflows are absent from the crate archive"
        )?;
        return Ok(());
    }
    let workflow = fs::read_to_string(root.join(".github/workflows/maven.yml"))?;
    assert_eq!(workflow.matches("- target:").count(), 5);
    for text in [
        "linux-x86_64",
        "linux-aarch64",
        "macos-x86_64",
        "macos-aarch64",
        "windows-x86_64",
        "needs: [assemble, replay]",
        "if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/v')",
        "RICEMATH_BLACKHOLE_LIB",
        "com.ricemath.blackhole.ReplayTest",
        "java/test/com/ricemath/blackhole/Check.java",
    ] {
        assert!(workflow.contains(text), "workflow lacks {text}");
    }
    Ok(())
}

#[test]
fn pom_version_mismatch_fails_the_gate_check() -> Result<(), Box<dyn Error>> {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join("tools").is_dir() || !root.join("java").is_dir() {
        writeln!(
            std::io::stderr(),
            "SKIP: Java gate tools are absent from the crate archive"
        )?;
        return Ok(());
    }
    let temporary = std::env::temp_dir().join(format!("blackhole-pom-{}", std::process::id()));
    fs::create_dir_all(temporary.join("java"))?;
    fs::copy(root.join("java/pom.xml"), temporary.join("java/pom.xml"))?;
    let cargo = fs::read_to_string(root.join("Cargo.toml"))?;
    fs::write(
        temporary.join("Cargo.toml"),
        cargo.replace(
            &format!("version = \"{}\"", env!("CARGO_PKG_VERSION")),
            "version = \"mismatched-version\"",
        ),
    )?;
    let output = Command::new("python3")
        .arg("-I")
        .arg(root.join("tools/check_java_pom.py"))
        .arg(&temporary)
        .output()?;
    fs::remove_dir_all(temporary)?;
    assert!(!output.status.success());
    assert!(String::from_utf8_lossy(&output.stderr).contains("POM/Cargo version mismatch"));
    let valid = Command::new("python3")
        .arg("-I")
        .arg(root.join("tools/check_java_pom.py"))
        .arg(&root)
        .output()?;
    assert!(valid.status.success());
    Ok(())
}
