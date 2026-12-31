//! Reads a file `ricemath.yml` and applies its section `blackhole`.
//! Run: `cargo run --example read_config -- examples/ricemath.yml`

use std::io::Write;

use ricemath_blackhole::Settings;

fn main() -> std::io::Result<()> {
    let path = std::env::args()
        .nth(1)
        .unwrap_or_else(|| "examples/ricemath.yml".to_string());
    let text = std::fs::read_to_string(&path)?;
    let mut settings = Settings::DEFAULT;
    let mut out = std::io::stdout().lock();
    match settings.apply_yaml(&text) {
        Ok(n) => writeln!(
            out,
            "{n} lines applied; fingerprint {:016x}",
            settings.fingerprint()
        )?,
        Err(e) => writeln!(out, "error in {path}: {e} (bytes {}..{})", e.start, e.end)?,
    }
    Ok(())
}
