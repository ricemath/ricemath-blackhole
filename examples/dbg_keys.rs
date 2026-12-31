//! Prints each setting key with its default value.

use std::io::Write;

use ricemath_blackhole::Settings;

fn main() -> std::io::Result<()> {
    let mut out = std::io::stdout().lock();
    for i in Settings::info() {
        match Settings::DEFAULT.get(i.key) {
            Some(m) => writeln!(out, "{} {}", i.key, m.value())?,
            None => writeln!(out, "{} (a named set)", i.key)?,
        }
    }
    Ok(())
}
