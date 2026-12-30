//! The error type of the library.

use core::fmt;

/// The plain error of the library. Each variant names the argument that is wrong.
///
/// ```
/// use ricemath_blackhole::Error;
/// let e = Error::OutOfRange { argument: "spin" };
/// assert_eq!(e.to_string(), "argument `spin` is outside its range");
/// ```
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum Error {
    /// An argument is outside the range where the formula is defined.
    OutOfRange {
        /// The name of the argument.
        argument: &'static str,
    },
    /// A result is not finite (infinite or NaN).
    NotFinite {
        /// The name of the argument that gave the result.
        argument: &'static str,
    },
}

impl fmt::Display for Error {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Error::OutOfRange { argument } => {
                write!(f, "argument `{argument}` is outside its range")
            }
            Error::NotFinite { argument } => {
                write!(f, "the result is not finite for argument `{argument}`")
            }
        }
    }
}

#[cfg(feature = "std")]
impl core::error::Error for Error {}
