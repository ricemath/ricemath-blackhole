//! Coverage of the C number forms against the shared index.
#[test]
fn index_forms_have_exports_or_a_reason() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .unwrap();
    let index = std::fs::read_to_string(root.join("docs/number-forms.tsv")).unwrap();
    let header = std::fs::read_to_string(root.join("capi/include/ricemath_blackhole.h")).unwrap();
    let page = std::fs::read_to_string(root.join("docs/c-api.md")).unwrap();
    for line in index.lines().skip(1) {
        let cells: Vec<_> = line.split('\t').collect();
        let module = cells[0];
        let function = cells[1];
        for (column, suffix) in [(3, "f32"), (5, "ratio"), (6, "i64")] {
            if cells[column] == "-" {
                continue;
            }
            let name = format!("rm_blackhole_{module}_{function}_{suffix}");
            assert!(
                header.contains(&format!("int32_t {name}("))
                    || page.contains(&format!("`{module}::{function}`")),
                "missing {name}"
            );
        }
    }
}

#[test]
fn perl_page_explains_each_deferred_c_number_form() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .unwrap();
    let header = std::fs::read_to_string(root.join("capi/include/ricemath_blackhole.h")).unwrap();
    let page = std::fs::read_to_string(root.join("perl/README.md")).unwrap();
    let names: Vec<_> = header
        .lines()
        .filter_map(|line| line.strip_prefix("int32_t rm_blackhole_"))
        .filter_map(|line| line.split_once('(').map(|(name, _)| name))
        .collect();
    let mut count = 0;
    for name in &names {
        let Some((plain, suffix)) = name.rsplit_once('_') else {
            continue;
        };
        if !["f32", "ratio", "i64"].contains(&suffix) || !names.contains(&plain) {
            continue;
        }
        count += 1;
        assert!(
            page.lines().any(|line| line
                == format!(
                    "- `{name}` (plain): the forms of this language come with its own task"
                )),
            "Perl page has no reason for deferred C form {name}"
        );
    }
    assert!(count > 0, "the C header must contain number forms");
}
