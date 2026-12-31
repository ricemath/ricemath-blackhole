//! The task pages of docs/guide/: the Rust block of each page is a region of
//! `examples/guide_tasks.rs`, the output block is the output of that code, and the index
//! links each page. The test skips when the folder docs/guide is not there (unpacked crate).

#[path = "../examples/guide_tasks.rs"]
mod guide;

use std::path::PathBuf;

type Run = fn(&mut String) -> Result<(), Box<dyn core::error::Error>>;

const PAGES: [(&str, &str, Run); 5] = [
    (
        "horizon-radius-of-a-spinning-black-hole",
        "horizon_radius",
        guide::horizon_radius,
    ),
    (
        "isco-radius-and-efficiency-of-a-spinning-black-hole",
        "isco",
        guide::isco,
    ),
    (
        "gravitational-radius-of-a-mass",
        "gravitational_radius",
        guide::gravitational_radius,
    ),
    (
        "eddington-luminosity-of-a-black-hole",
        "eddington",
        guide::eddington,
    ),
    ("chirp-mass-of-a-binary", "chirp_mass", guide::chirp_mass),
];

fn guide_dir() -> Option<PathBuf> {
    let dir = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("docs/guide");
    if dir.is_dir() {
        Some(dir)
    } else {
        eprintln!("docs/guide is not here: the guide test is skipped");
        None
    }
}

/// The lines of a region of the example, without the 4 spaces of indent.
fn region(name: &str) -> String {
    let begin = format!("    // begin: {name}\n");
    let end = format!("    // end: {name}\n");
    let example = std::fs::read_to_string(
        PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("examples/guide_tasks.rs"),
    )
    .expect("example file");
    let rest = example.split_once(&begin).expect("begin marker").1;
    let body = rest.split_once(&end).expect("end marker").0;
    let mut text = String::from("fn main() -> Result<(), Box<dyn core::error::Error>> {\n");
    for line in body.lines() {
        text.push_str(line);
        text.push('\n');
    }
    text.push_str("    Ok(())\n}\n");
    text
}

/// The first block with this fence in the page.
fn block(page: &str, fence: &str) -> String {
    let start = format!("```{fence}\n");
    let rest = page.split_once(&start).expect("block is there").1;
    rest.split_once("```").expect("block ends").0.to_owned()
}

#[test]
fn rust_and_output_blocks_are_the_example() {
    let Some(dir) = guide_dir() else { return };
    for (slug, name, run) in PAGES {
        let page = std::fs::read_to_string(dir.join(format!("{slug}.md"))).expect("page");
        assert_eq!(block(&page, "rust"), region(name), "Rust block of {slug}");
        let mut out = String::new();
        run(&mut out).expect("valid example inputs");
        assert_eq!(block(&page, "text"), out, "output block of {slug}");
    }
}

#[test]
fn pages_have_the_sections_and_a_python_call() {
    let Some(dir) = guide_dir() else { return };
    for (slug, name, _) in PAGES {
        let page = std::fs::read_to_string(dir.join(format!("{slug}.md"))).expect("page");
        assert!(page.lines().count() <= 70, "{slug} is too long");
        for part in [
            "## Rust",
            "## Python",
            "## Inputs",
            "## Errors",
            "## Pitfalls",
            "## Related",
        ] {
            assert!(page.contains(part), "{slug} lacks {part}");
        }
        let python = block(&page, "python");
        let call = region(name);
        // The Python block calls the function that the Rust block calls.
        let function = call
            .lines()
            .map(str::trim)
            .filter(|l| !l.starts_with("use ") && !l.starts_with("fn "))
            .find_map(|l| l.split_once("::").map(|(_, r)| r))
            .and_then(|r| r.split('(').next())
            .expect("function name");
        assert!(
            python.contains(function),
            "{slug}: Python block lacks {function}"
        );
    }
}

#[test]
fn index_links_every_page() {
    let Some(dir) = guide_dir() else { return };
    let index = std::fs::read_to_string(dir.join("index.md")).expect("index");
    assert!(index.contains("## Which function do I need?"));
    for (slug, _, _) in PAGES {
        assert!(
            index.contains(&format!("]({slug}.md)")),
            "{slug} not linked"
        );
        assert!(dir.join(format!("{slug}.md")).is_file());
    }
    assert!(index.contains("](numbers-with-an-uncertainty.md)"));
}

/// Given a wrong result, when the output check runs, then it rejects the page.
#[test]
fn changed_result_is_rejected() {
    let Some(dir) = guide_dir() else { return };
    for (slug, _, run) in PAGES {
        let page = std::fs::read_to_string(dir.join(format!("{slug}.md"))).expect("page");
        let mut expected = String::new();
        run(&mut expected).expect("valid example inputs");
        let changed_output: String = expected
            .chars()
            .map(|c| if c.is_ascii_digit() { '0' } else { c })
            .collect();
        assert_ne!(changed_output, expected);
        let changed_page = page.replacen(&expected, &changed_output, 1);
        assert_ne!(block(&changed_page, "text"), expected, "{slug}");
    }
}

#[test]
fn complete_example_runs() {
    guide::main().expect("valid example inputs");
}

/// Given a changed guide result, when the Python checker runs, then it rejects it.
#[test]
fn python_checker_rejects_a_changed_result() {
    let Some(dir) = guide_dir() else { return };
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    let script = r#"
import pathlib
import runpy
import sys

checker = runpy.run_path(sys.argv[1])
for filename in sys.argv[2:]:
    page = pathlib.Path(filename).read_text(encoding="utf-8")
    expected = checker['block'](page, 'text')
    # Use the generated result so this regression test needs no native Python library.
    python = checker['block'](page, 'python')
    page = page.replace(python, f'print({expected!r}, end="")\n')
    checker['check'](page, filename)
    wrong = ''.join('0' if c.isdigit() else c for c in expected)
    changed = page.replace('```text\n' + expected, '```text\n' + wrong, 1)
    try:
        checker['check'](changed, filename)
    except ValueError:
        continue
    raise AssertionError(filename + ': a wrong result passed')
"#;
    let mut command = std::process::Command::new("python3");
    command
        .args(["-I", "-c", script])
        .arg(root.join("tools/document_examples.py"));
    for (slug, _, _) in PAGES {
        command.arg(dir.join(format!("{slug}.md")));
    }
    let output = command.output().expect("Python checker runs");
    assert!(
        output.status.success(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
}
