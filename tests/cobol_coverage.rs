//! Coverage of the C header by the COBOL package `cobol/`: each function of `capi/include/ricemath_blackhole.h`
//! has a quoted `CALL` name in cobol/ (the plain form and each uncertain form), or cobol/README.md names it with
//! a reason on a line that starts with `Not available:`.
use std::fs;
use std::path::{Path, PathBuf};

fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).to_path_buf()
}

/// The function names of the header, without the prefix `rm_blackhole_`.
fn header_functions(header: &str) -> Vec<String> {
    let mut out = Vec::new();
    for line in header.lines() {
        if let Some(rest) = line.strip_prefix("int32_t rm_blackhole_") {
            if let Some(end) = rest.find('(') {
                out.push(rest[..end].to_string());
            }
        }
    }
    out
}

fn is_md(path: &str) -> bool {
    Path::new(path)
        .extension()
        .is_some_and(|e| e.eq_ignore_ascii_case("md"))
}

fn collect(dir: &Path, out: &mut Vec<(String, String)>) {
    let mut entries: Vec<_> = fs::read_dir(dir)
        .expect("cobol/ folder")
        .map(|e| e.unwrap().path())
        .collect();
    entries.sort();
    for path in entries {
        if path.is_dir() {
            collect(&path, out);
        } else if let Some(ext) = path.extension().and_then(|e| e.to_str()) {
            if matches!(ext, "cob" | "cpy" | "md") {
                out.push((
                    path.to_string_lossy().into_owned(),
                    fs::read_to_string(&path).unwrap(),
                ));
            }
        }
    }
}

/// The functions of `names` that no file of `files` calls and that the README does not exempt with a reason.
fn missing(names: &[String], files: &[(String, String)]) -> Vec<String> {
    let mut out = Vec::new();
    for name in names {
        let direct = format!("\"rm_blackhole_{name}\"");
        let shim = format!("\"rmcb_{name}\"");
        let called = files
            .iter()
            .any(|(path, text)| !is_md(path) && (text.contains(&direct) || text.contains(&shim)));
        let exempt = files.iter().any(|(path, text)| {
            path.ends_with("README.md")
                && text.lines().any(|l| {
                    l.starts_with("Not available:")
                        && l.split(|c: char| !c.is_alphanumeric() && c != '_')
                            .any(|word| word == format!("rm_blackhole_{name}"))
                        && !l.to_lowercase().contains("not written yet")
                })
        });
        if !called && !exempt {
            out.push(name.clone());
        }
    }
    out
}

fn load() -> (Vec<String>, Vec<(String, String)>) {
    let header = fs::read_to_string(root().join("capi/include/ricemath_blackhole.h")).unwrap();
    let names = header_functions(&header);
    assert!(!names.is_empty(), "no function found in the C header");
    let mut files = Vec::new();
    collect(&root().join("cobol"), &mut files);
    (names, files)
}

#[test]
fn each_function_of_the_header_is_in_cobol() {
    let (names, files) = load();
    assert!(
        names.iter().any(|n| n.ends_with("_u")) && names.iter().any(|n| n.ends_with("_propagate"))
    );
    let gone = missing(&names, &files);
    assert!(
        gone.is_empty(),
        "functions that cobol/ does not have: {gone:?}"
    );
}

#[test]
fn a_copy_without_one_function_fails_and_names_it() {
    let (names, files) = load();
    for victim in [
        "kerr_isco_radius_rg",
        "kerr_isco_radius_rg_u",
        "settings_yaml",
    ] {
        assert!(
            names.iter().any(|n| n == victim),
            "{victim} is not in the header"
        );
        let direct = format!("\"rm_blackhole_{victim}\"");
        let shim = format!("\"rmcb_{victim}\"");
        let copy: Vec<(String, String)> = files
            .iter()
            .map(|(p, t)| {
                (
                    p.clone(),
                    t.replace(&direct, "\"gone\"").replace(&shim, "\"gone\""),
                )
            })
            .collect();
        let gone = missing(&names, &copy);
        assert_eq!(
            gone,
            vec![victim.to_string()],
            "the test must name the removed function"
        );
    }
}

#[test]
fn a_reason_that_says_not_written_yet_does_not_count() {
    let names = vec!["kerr_isco_radius_rg".to_string()];
    let good = vec![(
        "cobol/README.md".to_string(),
        "Not available: rm_blackhole_kerr_isco_radius_rg takes a struct.".to_string(),
    )];
    let bad = vec![(
        "cobol/README.md".to_string(),
        "Not available: rm_blackhole_kerr_isco_radius_rg is not written yet.".to_string(),
    )];
    assert_eq!(missing(&names, &good), Vec::<String>::new());
    assert_eq!(missing(&names, &bad), names);
}
