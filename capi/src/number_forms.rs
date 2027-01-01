//! Conversion at the C boundary for the generated number forms.
use super::{Error, RmBlackholeDetail, status_of_error};
use ricemath_blackhole::{ExactNumber, Fraction};

/// An exact fraction of two signed integers. A zero denominator is refused.
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RmRatio {
    /// The numerator.
    pub num: i64,
    /// The denominator; a negative sign is accepted and normalized.
    pub den: i64,
}

pub(super) fn ratio_input(
    value: RmRatio,
    argument: &'static str,
    rounded: bool,
    detail: *mut RmBlackholeDetail,
) -> Result<Fraction, i32> {
    let error = || status_of_error(Error::OutOfRange { argument }, detail);
    let fraction = Fraction::new(i128::from(value.num), i128::from(value.den)).ok_or_else(error)?;
    if rounded && fraction.denom() == 1 {
        let integer = i64::try_from(fraction.numer()).map_err(|_| error())?;
        integer.to_f64().ok_or_else(error)?;
    }
    Ok(fraction)
}

pub(super) fn ratio_output(value: Fraction) -> Result<RmRatio, Error> {
    let error = || Error::OutOfRange {
        argument: "exact ratio result",
    };
    Ok(RmRatio {
        num: i64::try_from(value.numer()).map_err(|_| error())?,
        den: i64::try_from(value.denom()).map_err(|_| error())?,
    })
}

// Exact result conversion is used when the shared index contains an exact formula.
const _: fn(Fraction) -> Result<RmRatio, Error> = ratio_output;
