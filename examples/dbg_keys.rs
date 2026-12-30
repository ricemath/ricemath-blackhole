//! Prints each setting key with its default value.
#![expect(
    clippy::print_stdout,
    reason = "test and example code: the lint is normal here"
)]

use ricemath_blackhole::Settings;

fn main() {
    for i in Settings::info() {
        match Settings::DEFAULT.get(i.key) {
            Some(m) => println!("{} {}", i.key, m.value()),
            None => println!("{} (a named set)", i.key),
        }
    }
}
