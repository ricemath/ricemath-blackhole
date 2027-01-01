//! Coverage for the first Perl language gap packet.
use std::{fs, path::Path};

#[test]
fn perl_packet_names_are_available_or_mapped() {
    // Given the C header, When checking this packet, Then Perl supplies all 54 functions.
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    if !root.join("perl").is_dir() {
        eprintln!("Perl repository folder is absent; skip repository coverage");
        return;
    }
    let header =
        fs::read_to_string(root.join("capi/include/ricemath_blackhole.h")).expect("read C header");
    let coverage =
        fs::read_to_string(root.join("docs/language-coverage.md")).expect("read language coverage");
    let generated = fs::read_to_string(root.join("perl/lib/Math/RiceMath/Blackhole/Functions.pm"))
        .expect("read generated Perl functions");
    let hand = fs::read_to_string(root.join("perl/lib/Math/RiceMath/Blackhole.pm"))
        .expect("read Perl implementation");
    let gaps = fs::read_to_string(root.join("tools/language_gaps/perl.txt"))
        .expect("read remaining Perl gaps");
    let mut count = 0;
    for line in header.lines() {
        let Some(rest) = line.strip_prefix("int32_t rm_blackhole_") else {
            continue;
        };
        let name = rest.split('(').next().expect("C function name");
        if !(name.ends_with("_with")
            || name.starts_with("batch_")
            || matches!(name, "settings_set_fraction" | "settings_validate"))
        {
            continue;
        }
        count += 1;
        if name.ends_with("_with") && !name.starts_with("batch_") {
            let target = name.strip_suffix("_with").expect("settings form suffix");
            assert!(
                coverage.contains(&format!(
                    "| perl | {name} | the name is {target} with the settings option |"
                )),
                "missing Perl name mapping: {name}"
            );
            assert!(generated.contains(&format!("sub Math::RiceMath::Blackhole::{target} ")));
        } else {
            assert!(
                generated.contains(&format!("sub Math::RiceMath::Blackhole::{name} "))
                    || hand.contains(&format!("sub {name} ")),
                "missing Perl function: {name}"
            );
        }
        assert!(!gaps.lines().any(|gap| gap == name), "still a gap: {name}");
    }
    assert_eq!(count, 54);
}
