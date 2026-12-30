//! Reads a file `ricemath.yml` and applies its section `blackhole`.
//! Run: `cargo run --example read_config -- examples/ricemath.yml`

#![expect(
    clippy::expect_used,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::print_stdout,
    reason = "test and example code: the lint is normal here"
)]

use ricemath_blackhole::Settings;

fn main() {
    let path = std::env::args()
        .nth(1)
        .unwrap_or_else(|| "examples/ricemath.yml".to_string());
    let text = std::fs::read_to_string(&path).expect("cannot read the config file");
    let mut settings = Settings::DEFAULT;
    match settings.apply_yaml(&text) {
        Ok(n) => println!(
            "{n} lines applied; fingerprint {:016x}",
            settings.fingerprint()
        ),
        Err(e) => println!("error in {path}: {e} (bytes {}..{})", e.start, e.end),
    }
}
