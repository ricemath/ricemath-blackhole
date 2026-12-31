//! Exact numbers: a fraction of two integers is rounded to `f64` one time only
//! (section 3 of `spec/exact.md`).

/// The largest size of a numerator or a denominator: 2^53.
const LIMIT: u64 = 1 << 53;

/// The `f64` nearest to `num/den`. `None` when `den` is below 1, or when `num` or `den` is above
/// 2^53 in size. With these limits the two conversions are exact and the one division is correctly
/// rounded.
///
/// ```
/// use ricemath_blackhole::exact::fraction;
/// assert_eq!(fraction(1, 4), Some(0.25));
/// assert_eq!(fraction(1, 0), None);
/// assert_eq!(fraction(i64::MIN, 1), None);
/// ```
///
/// # References
///
/// Method: `docs/methods/exact.md#fraction`.
/// Kind: definition; the method section gives the source or the derivation.
#[must_use]
pub const fn fraction(num: i64, den: i64) -> Option<f64> {
    if den < 1 || num.unsigned_abs() > LIMIT || den.unsigned_abs() > LIMIT {
        return None;
    }
    #[expect(
        clippy::cast_precision_loss,
        reason = "the limit keeps both integers exact in f64"
    )]
    Some(num as f64 / den as f64)
}

/// The same value as [`fraction`] for a `const` item of the library. A fraction that `fraction`
/// refuses stops the build.
///
/// ```ignore
/// const FOUR_405: f64 = exact::ratio(4, 405);
/// ```
pub(crate) const fn ratio(num: i64, den: i64) -> f64 {
    match fraction(num, den) {
        Some(v) => v,
        #[expect(
            clippy::panic,
            reason = "a refused fraction in a const item stops the build"
        )]
        None => panic!("exact::ratio: the fraction is refused"),
    }
}

#[rustfmt::skip]
#[path = "generated/exact.rs"]
mod forms;
pub use forms::*;

#[cfg(test)]
mod tests {
    use super::{fraction, ratio};

    const ONE_THIRD: f64 = ratio(1, 3);
    const FOUR_405: f64 = ratio(4, 405);
    const BIG: f64 = ratio(9_007_199_254_740_991, 9_007_199_254_740_992);

    fn bits_of(id: &str) -> u64 {
        let table = include_str!("../tests/fixtures/exact_numbers.tsv");
        let line = table
            .lines()
            .find(|l| l.split('\t').nth(1) == Some(id))
            .unwrap();
        u64::from_str_radix(line.split('\t').nth(4).unwrap(), 16).unwrap()
    }

    #[test]
    fn const_ratio_has_the_bits_of_the_fixture() {
        assert_eq!(ONE_THIRD.to_bits(), bits_of("1/3"));
        assert_eq!(BIG.to_bits(), bits_of("9007199254740991/9007199254740992"));
        assert_eq!(FOUR_405.to_bits(), bits_of("4/405"));
    }

    #[test]
    fn refusals() {
        assert_eq!(fraction(1, 0), None);
        assert_eq!(fraction(1, -3), None);
        assert_eq!(fraction(i64::MIN, 1), None);
        assert_eq!(fraction(1, i64::MIN), None);
        assert_eq!(fraction(1 << 53, 1), Some(9_007_199_254_740_992.0));
        assert_eq!(fraction((1 << 53) + 1, 1), None);
    }
}
