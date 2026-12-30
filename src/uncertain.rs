//! Measured and exact numbers, results with a standard deviation, and budgets.
//! See `spec/uncertainty.md`.

use crate::error::Error;
use core::fmt;
use num_core::measured::UncertainError as SharedError;

pub use num_core::Fraction;
pub use num_core::measured::{Field, Measured, Unavailable, Uncertain, Warning, WarningKind};

/// Makes a measured number whose parts the caller has already checked (for the constant tables).
/// A standard deviation that is negative, infinite or NaN gives an exact number.
pub(crate) fn raw(value: f64, std_dev: f64) -> Measured<f64> {
    Measured::new(value, std_dev).unwrap_or(Measured::exact(value))
}

/// The error of the forms with uncertainty.
///
/// ```
/// use ricemath_blackhole::UncertainError;
/// let e = UncertainError::BadStdDev { input: "mass" };
/// assert_eq!(e.to_string(), "std_dev of input `mass` is negative, infinite or NaN");
/// ```
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum UncertainError {
    /// A standard deviation is negative, infinite or NaN (`input` is empty when unknown).
    BadStdDev {
        /// The name of the input.
        input: &'static str,
    },
    /// A correlation matrix is refused.
    BadCorrelation {
        /// Why.
        reason: &'static str,
    },
    /// An output is not available.
    Unavailable(Unavailable),
    /// The plain error.
    Plain(Error),
}

impl From<SharedError> for UncertainError {
    fn from(e: SharedError) -> Self {
        match e {
            SharedError::BadStdDev { input } => UncertainError::BadStdDev { input },
            SharedError::BadCorrelation { reason } => UncertainError::BadCorrelation { reason },
            SharedError::Unavailable(u) => UncertainError::Unavailable(u),
            // The shared enum is non-exhaustive; a new kind is a bad standard deviation here.
            _ => UncertainError::BadStdDev { input: "" },
        }
    }
}

impl From<Error> for UncertainError {
    fn from(e: Error) -> Self {
        UncertainError::Plain(e)
    }
}

impl fmt::Display for UncertainError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            UncertainError::BadStdDev { input: "" } => {
                write!(f, "std_dev is negative, infinite or NaN")
            }
            UncertainError::BadStdDev { input } => {
                write!(f, "std_dev of input `{input}` is negative, infinite or NaN")
            }
            UncertainError::BadCorrelation { reason } => write!(f, "correlation matrix {reason}"),
            UncertainError::Unavailable(u) => u.fmt(f),
            UncertainError::Plain(e) => e.fmt(f),
        }
    }
}

#[cfg(feature = "std")]
impl core::error::Error for UncertainError {}

/// The result of a `_propagate` form with one output.
///
/// ```
/// use ricemath_blackhole::{Propagated, Uncertain};
/// let p = Propagated { output: Uncertain { value: 1.0, std_dev: 0.1, warning: None }, gradient: [2.0] };
/// assert_eq!(p.gradient[0], 2.0);
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Propagated<T, const N: usize> {
    /// The value and its standard deviation.
    pub output: Uncertain<T>,
    /// The partial derivative of the output for each input.
    pub gradient: [T; N],
}

/// The result of a `_budget` form: three parts and the total.
///
/// ```
/// use ricemath_blackhole::Budget;
/// let b = Budget { value: 1.0, from_inputs: 3.0, from_settings: 0.0, scatter: 4.0, total: 5.0, warning: None };
/// assert_eq!(b.total, 5.0);
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
#[must_use]
pub struct Budget<T> {
    /// The value.
    pub value: T,
    /// The standard deviation from the inputs of the caller.
    pub from_inputs: T,
    /// The standard deviation from the settings and the coefficients of the calibration set.
    pub from_settings: T,
    /// The standard deviation from the intrinsic scatter.
    pub scatter: T,
    /// The square root of the sum of the squares of the three parts.
    pub total: T,
    /// A warning, when there is one.
    pub warning: Option<Warning>,
}

/// Changes a result in log10 (with its standard deviation in dex) to linear form.
/// It gives the value and the lower and upper bound at one standard deviation.
///
/// ```
/// use ricemath_blackhole::{linear_from_log10, Measured};
/// let (v, lo, hi) = linear_from_log10(Measured::new(2.0, 0.0).unwrap());
/// assert!((v - 100.0).abs() < 1e-12 && lo == v && hi == v);
/// ```
///
/// # References
///
/// Method: `docs/methods/uncertain.md#linear_from_log10`.
/// Kind: definition; the method section gives the source or the derivation.
#[must_use]
pub fn linear_from_log10(value_dex: Measured<f64>) -> (f64, f64, f64) {
    let (v, s) = (value_dex.value(), value_dex.std_dev());
    (
        libm::pow(10.0, v),
        libm::pow(10.0, v - s),
        libm::pow(10.0, v + s),
    )
}

/// Changes a linear measured number to log10 with the standard deviation in dex (first order).
///
/// # Errors
/// `Plain(OutOfRange)` when the value is not finite and above 0.
///
/// ```
/// use ricemath_blackhole::{log10_from_linear, Measured};
/// let d = log10_from_linear(Measured::exact(1000.0)).unwrap();
/// assert!((d.value() - 3.0).abs() < 1e-12 && d.std_dev() == 0.0);
/// ```
///
/// # References
///
/// Method: `docs/methods/uncertain.md#log10_from_linear`.
/// Kind: derived; the method section gives the source or the derivation.
pub fn log10_from_linear(value: Measured<f64>) -> Result<Measured<f64>, UncertainError> {
    let v = value.value();
    if !(v.is_finite() && v > 0.0) {
        return Err(Error::OutOfRange { argument: "value" }.into());
    }
    Ok(raw(
        libm::log10(v),
        value.std_dev() / (v * core::f64::consts::LN_10),
    ))
}

/// The square root of the sum of the squares of the three parts of a budget.
#[expect(
    dead_code,
    reason = "the budget rules are written ahead of their callers"
)]
pub(crate) fn budget_total(from_inputs: f64, from_settings: f64, scatter: f64) -> f64 {
    libm::sqrt(from_inputs * from_inputs + from_settings * from_settings + scatter * scatter)
}

/// The scatter part for a result: `scatter` for a log10 result, ln(10) times the value times `scatter` else.
#[expect(
    dead_code,
    reason = "the budget rules are written ahead of their callers"
)]
pub(crate) fn scatter_part(value: f64, scatter_dex: f64, is_log10: bool) -> f64 {
    if is_log10 {
        scatter_dex
    } else {
        core::f64::consts::LN_10 * value.abs() * scatter_dex
    }
}

/// Builds a budget from its three parts.
#[expect(
    dead_code,
    reason = "the budget rules are written ahead of their callers"
)]
pub(crate) fn make_budget(
    value: f64,
    from_inputs: f64,
    from_settings: f64,
    scatter: f64,
    warning: Option<Warning>,
) -> Budget<f64> {
    Budget {
        value,
        from_inputs,
        from_settings,
        scatter,
        total: budget_total(from_inputs, from_settings, scatter),
        warning,
    }
}
