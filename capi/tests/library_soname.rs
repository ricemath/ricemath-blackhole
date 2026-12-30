//! Linux: the shared library carries a short SONAME, and a program linked with the full path
//! records that short name in NEEDED.

use std::fs;
use std::path::PathBuf;
use std::process::Command;

#[test]
fn soname_is_the_short_name_and_needed_has_only_short_names() -> Result<(), String> {
    #[cfg(not(target_os = "linux"))]
    {
        // `readelf` is the Linux check. The macOS install name is checked in c-release.yml.
        return Ok(());
    }
    #[cfg(target_os = "linux")]
    check_linux_soname()
}

#[cfg(target_os = "linux")]
fn check_linux_soname() -> Result<(), String> {
    let lib = shared_object()?;
    let shown = lib.display().to_string();
    let lib = lib
        .canonicalize()
        .map_err(|err| format!("canonicalize {shown}: {err}"))?;
    let short = short_soname();
    let so_text = output_text("readelf", &["-d".as_ref(), lib.as_os_str()])?;
    let sonames = bracket_values(&so_text, "Library soname:");
    if sonames != [short.clone()] {
        return Err(format!("readelf -d\n{so_text}"));
    }

    let dir =
        std::env::temp_dir().join(format!("ricemath-blackhole-soname-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).map_err(|err| format!("create {}: {err}", dir.display()))?;
    let source = dir.join("need.c");
    let program = dir.join("need");
    fs::write(
        &source,
        "#include \"ricemath_blackhole.h\"\n\
         \n\
         int main(void) {\n\
             size_t n = 0;\n\
             return rm_blackhole_settings_size(&n);\n\
         }\n",
    )
    .map_err(|err| format!("write {}: {err}", source.display()))?;
    let include = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("include");
    let link = output_status(
        "cc",
        &[
            "-std=c99".as_ref(),
            "-Wall".as_ref(),
            "-Wextra".as_ref(),
            "-Werror".as_ref(),
            "-pedantic".as_ref(),
            "-I".as_ref(),
            include.as_os_str(),
            source.as_os_str(),
            lib.as_os_str(),
            "-lm".as_ref(),
            "-ldl".as_ref(),
            "-lpthread".as_ref(),
            "-o".as_ref(),
            program.as_os_str(),
        ],
    )?;
    if !link.success {
        return Err(format!("cc failed\n{}", link.stderr));
    }
    let prog_text = output_text("readelf", &["-d".as_ref(), program.as_os_str()])?;
    let needed = bracket_values(&prog_text, "Shared library:");
    if !needed.contains(&short) {
        return Err(format!("NEEDED lacks {short}\n{prog_text}"));
    }
    if needed.iter().any(|name| name.contains('/')) {
        return Err(format!("NEEDED keeps a path: {needed:?}\n{prog_text}"));
    }
    let _ = fs::remove_dir_all(&dir);
    Ok(())
}

#[cfg(target_os = "linux")]
fn short_soname() -> String {
    let name = env!("CARGO_PKG_NAME").replace('-', "_");
    format!("lib{name}.so")
}

#[cfg(target_os = "linux")]
fn shared_object() -> Result<PathBuf, String> {
    // `cargo test` does not build the shared library, and an old file may be in target/,
    // so build it here first.
    let cargo = env!("CARGO");
    let package = env!("CARGO_PKG_NAME");
    let built = Command::new(cargo)
        .args(["build", "--offline", "-p", package])
        .output()
        .map_err(|err| format!("cargo build did not start: {err}"))?;
    if !built.status.success() {
        return Err(format!(
            "cargo build failed\n{}",
            String::from_utf8_lossy(&built.stderr)
        ));
    }
    let target = match std::env::var_os("CARGO_TARGET_DIR") {
        Some(dir) => PathBuf::from(dir),
        None => PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("..")
            .join("target"),
    };
    let path = target.join("debug").join(short_soname());
    if !path.is_file() {
        return Err(format!("missing shared library {}", path.display()));
    }
    Ok(path)
}

#[cfg(target_os = "linux")]
fn bracket_values(text: &str, marker: &str) -> Vec<String> {
    let mut values = Vec::new();
    for line in text.lines() {
        let Some((_, after_marker)) = line.split_once(marker) else {
            continue;
        };
        let Some((_, after_open)) = after_marker.split_once('[') else {
            continue;
        };
        let Some((inside, _)) = after_open.split_once(']') else {
            continue;
        };
        values.push(inside.to_string());
    }
    values
}

#[cfg(target_os = "linux")]
struct Ran {
    success: bool,
    stdout: String,
    stderr: String,
}

#[cfg(target_os = "linux")]
fn output_text(program: &str, args: &[&std::ffi::OsStr]) -> Result<String, String> {
    let ran = run(program, args)?;
    if !ran.success {
        return Err(format!("{program} failed\n{}", ran.stderr));
    }
    Ok(ran.stdout)
}

#[cfg(target_os = "linux")]
fn output_status(program: &str, args: &[&std::ffi::OsStr]) -> Result<Ran, String> {
    run(program, args)
}

#[cfg(target_os = "linux")]
fn run(program: &str, args: &[&std::ffi::OsStr]) -> Result<Ran, String> {
    let out = Command::new(program)
        .args(args)
        .output()
        .map_err(|err| format!("{program} did not start: {err}"))?;
    Ok(Ran {
        success: out.status.success(),
        stderr: format!(
            "{}{}",
            String::from_utf8_lossy(&out.stderr),
            String::from_utf8_lossy(&out.stdout)
        ),
        stdout: String::from_utf8_lossy(&out.stdout).into_owned(),
    })
}
