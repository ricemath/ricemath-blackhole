//! Given the `NuGet` inputs, when packaging runs, then the package replays without an external library.
use std::{fs, path::PathBuf};

fn read(folder: &str, file: &str) -> Option<String> {
    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    if !root.join(folder).is_dir() {
        eprintln!("SKIP: {folder} is absent from the crate archive");
        return None;
    }
    Some(fs::read_to_string(root.join(folder).join(file)).expect("required NuGet input"))
}

#[test]
fn package_replay_uses_only_the_local_package() {
    let Some(script) = read("csharp", "pack.sh") else {
        return;
    };
    for required in [
        "unset RMB_CAPI_LIBRARY LD_LIBRARY_PATH DYLD_LIBRARY_PATH",
        "--source \"$out/pkg\"",
        "<clear />",
        "<PackageReference Include=\"RiceMath.Blackhole\"",
        "cp csharp/tests/*.cs",
        "Ricemath.Blackhole.PackageTests.dll",
    ] {
        assert!(script.contains(required), "pack.sh lacks {required}");
    }
    assert!(!script.contains("ProjectReference"));
}

#[test]
fn package_metadata_and_native_assets_are_declared() {
    let Some(project) = read("csharp", "Ricemath.Blackhole.csproj") else {
        return;
    };
    for required in [
        "<PackageId>RiceMath.Blackhole</PackageId>",
        "<Authors>Kevin J. Rice</Authors>",
        "<PackageLicenseExpression>MIT OR Apache-2.0</PackageLicenseExpression>",
        "<PackageReadmeFile>README.md</PackageReadmeFile>",
        "<GenerateDocumentationFile>true</GenerateDocumentationFile>",
        "$(NativeDir)",
        "runtimes/",
    ] {
        assert!(project.contains(required), "project lacks {required}");
    }
    assert!(!project.contains("PackageReference"));
}

#[test]
fn workflow_builds_and_replays_all_five_platforms_without_publishing() {
    let Some(workflow) = read(".github", "workflows/nuget.yml") else {
        return;
    };
    for rid in [
        "linux-x64",
        "linux-arm64",
        "osx-x64",
        "osx-arm64",
        "win-x64",
    ] {
        assert!(workflow.contains(&format!("rid: {rid}")), "missing {rid}");
    }
    for required in [
        "bash csharp/pack.sh target/csharp/native",
        "name: nuget-package",
        "merge-multiple: true",
    ] {
        assert!(workflow.contains(required), "workflow lacks {required}");
    }
    assert!(!workflow.contains("nuget push"));
    assert!(!workflow.contains("contents: write"));
    let Some(gate) = read("tools", "gate.d/53-nuget.sh") else {
        return;
    };
    assert!(
        gate.find("cargo build").expect("C build")
            < gate.find("bash csharp/pack.sh").expect("pack replay")
    );
}
