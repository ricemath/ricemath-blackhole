//! Repository checks for the self-contained Java distribution.

use std::error::Error;
use std::fs;
use std::path::PathBuf;

#[test]
fn java_jar_has_metadata_loader_and_offline_replay() -> Result<(), Box<dyn Error>> {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join("java").is_dir() {
        return Ok(());
    }
    let pom = fs::read_to_string(root.join("java/pom.xml"))?;
    for text in ["<artifactId>ricemath-blackhole</artifactId>", "maven-source-plugin", "maven-javadoc-plugin"] {
        assert!(pom.contains(text), "POM lacks {text}");
    }
    let loader = fs::read_to_string(root.join("java/src/com/ricemath/blackhole/NativeLibrary.java"))?;
    for text in ["ricemath.blackhole.lib", "RICEMATH_BLACKHOLE_LIB", "getResourceAsStream", "createTempDirectory"] {
        assert!(loader.contains(text), "loader lacks {text}");
    }
    let gate = fs::read_to_string(root.join("tools/java_jar_test.sh"))?;
    assert!(gate.contains("jar --create"));
    assert!(gate.contains("env -u RICEMATH_BLACKHOLE_LIB"));
    Ok(())
}
