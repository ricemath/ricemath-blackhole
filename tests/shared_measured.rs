//! A shared measured value goes into a `_u` function; `from_fraction` gives no uncertainty;
//! the shared error becomes the library error with the same text.

use num_core::Fraction;
use num_core::measured::Measured as SharedMeasured;
use ricemath_blackhole::{Measured, UncertainError};

fn make(sd: f64) -> Result<Measured<f64>, UncertainError> {
    Ok(SharedMeasured::new(1.0, sd)?)
}

#[test]
fn local_and_shared_measured_are_one_type() {
    let shared: SharedMeasured<f64> = SharedMeasured::new(2.0, 0.1).unwrap();
    let local: Measured<f64> = shared;
    assert_eq!((local.value(), local.std_dev()), (2.0, 0.1));
}

#[test]
fn from_fraction_has_no_uncertainty() {
    let m = Measured::<f64>::from_fraction(Fraction::new(1, 4).unwrap()).unwrap();
    assert_eq!((m.value(), m.std_dev()), (0.25, 0.0));
}

#[test]
fn shared_error_text_is_the_same() {
    let e = make(-1.0).unwrap_err();
    assert_eq!(e, UncertainError::BadStdDev { input: "" });
    assert_eq!(e.to_string(), "std_dev is negative, infinite or NaN");
    assert!(make(0.5).is_ok());
}

#[test]
fn shared_value_goes_into_a_u_function() {
    let m: SharedMeasured<f64> = SharedMeasured::new(10.0, 0.5).unwrap();
    let r = ricemath_blackhole::kerr::gravitational_radius_u(
        &ricemath_blackhole::Settings::default(),
        m,
    )
    .unwrap();
    assert!(r.value > 0.0 && r.std_dev > 0.0);
}
