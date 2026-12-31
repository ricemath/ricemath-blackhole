//! CPAN archive metadata and workflow contract, checked only in the repository.
use std::fs;
use std::path::Path;

#[test]
fn cpan_archive_has_metadata_and_a_tag_guarded_workflow() -> Result<(), Box<dyn core::error::Error>>
{
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("perl").is_dir() || !root.join(".github").is_dir() {
        eprintln!("SKIP: Perl package and workflows are not in the crate archive");
        return Ok(());
    }
    let cargo = fs::read_to_string(root.join("Cargo.toml"))?;
    let version = cargo
        .lines()
        .find_map(|line| {
            line.strip_prefix("version = \"")
                .and_then(|v| v.strip_suffix('"'))
        })
        .ok_or("Cargo package version is missing")?;
    let module = fs::read_to_string(root.join("perl/lib/Math/RiceMath/Blackhole.pm"))?;
    assert!(module.contains(&format!("our $VERSION = 'v{version}';")));
    let metadata = fs::read_to_string(root.join("perl/Makefile.PL"))?;
    for required in [
        "Kevin J. Rice <info@ricemath.com>",
        "apache_2_0",
        "FFI::CheckLib",
        "META_MERGE",
        "https://ricemath.com",
        "https://github.com/ricemath/ricemath-blackhole/issues",
    ] {
        assert!(metadata.contains(required), "Makefile.PL lacks {required}");
    }
    let manifest = fs::read_to_string(root.join("perl/MANIFEST"))?;
    for required in ["Changes", "LICENSE", "README.md", "t/07-loader.t"] {
        assert!(manifest.lines().any(|line| line == required));
        assert!(root.join("perl").join(required).is_file());
    }
    let workflow = fs::read_to_string(root.join(".github/workflows/cpan.yml"))?;
    for required in [
        "tags: [\"v*\", \"perl-v*\"]",
        "workflow_dispatch:",
        "contents: read",
        "needs: test",
        "environment: cpan",
        "if: github.event_name == 'push' && (startsWith(github.ref, 'refs/tags/v') || startsWith(github.ref, 'refs/tags/perl-v'))",
        "make distcheck",
        "make dist",
        "PERLRMATHBLACKHOLE_LIB=",
        "Math-RiceMath-Blackhole-",
        "ricemath-blackhole-capi",
        "Verify tag version",
        "Skip an existing MetaCPAN release",
        "cpan-upload",
        "PERL5LIB=",
        "GITHUB_PATH",
    ] {
        assert!(workflow.contains(required), "cpan.yml lacks {required}");
    }
    assert!(
        !workflow.contains("Alien::RiceMath"),
        "Alien must stay optional"
    );
    Ok(())
}
