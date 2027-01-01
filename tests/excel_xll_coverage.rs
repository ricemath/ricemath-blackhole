//! Coverage of the C header by the Excel add-in `excel-xll/`: each function of the header (plain form, each `_u`
//! and `_propagate` form) is in the lists and in the generated wrappers, or `excel-xll/README.md` names it with a
//! reason. The names are read from the header; no count is written here.

use std::collections::BTreeSet;
use std::fs;

const MODULES: [&str; 9] = [
    "kerr",
    "accretion",
    "winds",
    "subgrid",
    "tde",
    "binary",
    "gw",
    "remnant",
    "orbit",
];

fn read(path: &str) -> String {
    let full = format!("{}/{path}", env!("CARGO_MANIFEST_DIR"));
    fs::read_to_string(&full).unwrap_or_else(|e| panic!("cannot read {full}: {e}"))
}

/// The wanted names: `module_name` for the plain form, `module_name_u` and `module_name_propagate`.
fn header_names(header: &str) -> BTreeSet<String> {
    let mut out = BTreeSet::new();
    for line in header.lines() {
        let Some(rest) = line.strip_prefix("int32_t rm_blackhole_") else {
            continue;
        };
        let name = rest.split('(').next().unwrap_or("");
        if !MODULES.iter().any(|m| name.starts_with(&format!("{m}_"))) {
            continue;
        }
        let (base, suffix) = if let Some(b) = name.strip_suffix("_propagate") {
            (b, "_propagate")
        } else if let Some(b) = name.strip_suffix("_u") {
            (b, "_u")
        } else if let Some(b) = name.strip_suffix("_with") {
            (b, "")
        } else {
            (name, "")
        };
        out.insert(format!("{base}{suffix}"));
    }
    out
}

/// The names that the add-in has: the lists and the wrappers must agree.
fn xll_names(list: &str, ulist: &str, wrappers: &str) -> BTreeSet<String> {
    let mut out = BTreeSet::new();
    let first = |line: &str, mark: &str| -> Option<String> {
        let rest = line.strip_prefix(mark)?;
        Some(rest.split(',').next()?.to_string())
    };
    for line in list.lines() {
        if let Some(n) = first(line, "RMX_UDF(") {
            if wrappers.contains(&format!("LPXLOPER12 RMX_CALL rmx_{n}(")) {
                out.insert(n);
            }
        }
    }
    for line in ulist.lines() {
        if let Some(n) = first(line, "RMX_UDF_U(") {
            if wrappers.contains(&format!("RMX_CALL rmx_{n}_u(")) {
                out.insert(format!("{n}_u"));
            }
            if wrappers.contains(&format!("RMX_CALL rmx_{n}_p(")) {
                out.insert(format!("{n}_propagate"));
            }
        }
    }
    out
}

/// A line of the README: "Not in the add-in: `name`: reason". "not written yet" is no reason.
fn readme_reasons(readme: &str) -> BTreeSet<String> {
    let mut out = BTreeSet::new();
    for line in readme.lines() {
        let Some(rest) = line.strip_prefix("Not in the add-in: `") else {
            continue;
        };
        let Some((name, reason)) = rest.split_once("`:") else {
            continue;
        };
        let reason = reason.trim().to_lowercase();
        if reason.len() > 10 && !reason.contains("not written yet") {
            out.insert(name.to_string());
        }
    }
    out
}

fn missing(header: &str, list: &str, ulist: &str, wrappers: &str, readme: &str) -> Vec<String> {
    let want = header_names(header);
    assert!(!want.is_empty(), "no function found in the C header");
    let have = xll_names(list, ulist, wrappers);
    let excused = readme_reasons(readme);
    want.into_iter()
        .filter(|n| !have.contains(n) && !excused.contains(n))
        .collect()
}

fn files() -> [String; 5] {
    [
        read("capi/include/ricemath_blackhole.h"),
        read("excel-xll/src/udf_list.h"),
        read("excel-xll/src/udf_u_list.h"),
        read("excel-xll/generated/udf_wrappers.c"),
        read("excel-xll/README.md"),
    ]
}

#[test]
fn the_add_in_has_each_function_of_the_header() {
    let [h, l, u, w, r] = files();
    assert!(
        header_names(&h).len() > 50,
        "the header gives too few names"
    );
    assert_eq!(missing(&h, &l, &u, &w, &r), Vec::<String>::new());
}

#[test]
fn a_copy_without_one_function_fails_and_names_it() {
    let [h, l, u, w, r] = files();
    let victim = "kerr_isco_radius_rg";
    let cut = |text: &str, mark: &str| -> String {
        text.lines()
            .filter(|x| !x.starts_with(&format!("{mark}({victim},")))
            .collect::<Vec<_>>()
            .join("\n")
    };
    assert_eq!(
        missing(&h, &cut(&l, "RMX_UDF"), &u, &w, &r),
        vec![victim.to_string()]
    );
    let gone = missing(&h, &l, &cut(&u, "RMX_UDF_U"), &w, &r);
    assert_eq!(
        gone,
        vec![format!("{victim}_propagate"), format!("{victim}_u")]
    );
    let no_wrapper = w.replace(
        &format!("RMX_CALL rmx_{victim}_u("),
        "RMX_CALL rmx_other_u(",
    );
    assert_eq!(
        missing(&h, &l, &u, &no_wrapper, &r),
        vec![format!("{victim}_u")]
    );
}

#[test]
fn a_reason_in_the_readme_excuses_a_function_but_not_written_yet_does_not() {
    let [h, l, u, w, r] = files();
    let l2: String = l
        .lines()
        .filter(|x| !x.starts_with("RMX_UDF(kerr_isco_radius_rg,"))
        .collect::<Vec<_>>()
        .join("\n");
    let good = "Not in the add-in: `kerr_isco_radius_rg`: Excel cannot show this result.";
    let bad = "Not in the add-in: `kerr_isco_radius_rg`: not written yet.";
    assert_eq!(
        missing(&h, &l2, &u, &w, &format!("{r}\n{good}")),
        Vec::<String>::new()
    );
    assert_eq!(
        missing(&h, &l2, &u, &w, &format!("{r}\n{bad}")),
        vec!["kerr_isco_radius_rg".to_string()]
    );
}

#[test]
fn the_user_page_has_its_mark_and_names_no_registry() {
    let readme = read("excel-xll/README.md");
    assert!(readme.contains("<!-- user-page -->"));
    for word in ["crates.io", "PyPI", "npm install"] {
        assert!(!readme.contains(word), "the page names a registry: {word}");
    }
}

#[test]
fn settings_and_batch_gaps_have_worksheet_exports_or_documented_names() {
    // Given C settings and batch calls, When checking the XLL surface, Then each has an export or a named equivalent.
    let header = read("capi/include/ricemath_blackhole.h");
    let coverage = read("docs/language-coverage.md");
    let wrappers = read("excel-xll/generated/udf_wrappers.c");
    let settings = read("excel-xll/src/udf_settings.c");
    for line in header.lines() {
        let Some(rest) = line.strip_prefix("int32_t rm_blackhole_") else {
            continue;
        };
        let name = rest.split('(').next().unwrap_or("");
        if !(name.ends_with("_with")
            || name.starts_with("batch_")
            || [
                "settings_set",
                "settings_set_fraction",
                "settings_set_named",
                "settings_validate",
                "settings_fingerprint",
            ]
            .contains(&name))
        {
            continue;
        }
        if let Some(base) = name
            .strip_suffix("_with")
            .filter(|n| !n.starts_with("batch_"))
        {
            assert!(coverage.contains(&format!(
                "| excel-xll | {name} | the name is BLACKHOLE_{} |",
                base.to_uppercase()
            )));
            assert!(wrappers.contains(&format!("RMX_CALL rmx_{base}(")));
            assert!(wrappers.contains(&format!("rmx_xl_plain(RMX_IDX_{base}, a, settings)")));
        }
        assert!(
            coverage.contains(&format!("| excel-xll | {name} | the name is BLACKHOLE_"))
                || wrappers.contains(&format!("RMX_CALL rmx_{name}("))
                || settings.contains(&format!("RMX_CALL rmx_{name}(")),
            "no worksheet export or documented name for {name}"
        );
    }
}
