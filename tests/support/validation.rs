//! Prints the largest value difference of a fixture test when `RICEMATH_VALIDATION_PRINT` is set.
//! `tools/validation_report.py` runs the fixture tests with the variable and reads these lines.

/// One line for a checked point: function, relative difference, limit of the test.
pub(crate) fn note(function: &str, got: f64, want: f64, limit: f64) {
    if std::env::var_os("RICEMATH_VALIDATION_PRINT").is_none() {
        return;
    }
    let name = function.split(':').next().unwrap_or(function);
    let diff = if got.partial_cmp(&want) == Some(core::cmp::Ordering::Equal) {
        0.0
    } else if want != 0.0 {
        (got - want).abs() / want.abs()
    } else {
        (got - want).abs()
    };
    eprintln!("VALIDATION\t{name}\t{diff:e}\t{limit:e}");
}
