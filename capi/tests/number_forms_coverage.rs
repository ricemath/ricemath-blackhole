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
