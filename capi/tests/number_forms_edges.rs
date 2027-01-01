//! Boundary cases of the C number forms; values are constructed from integer operations.
use core::ptr::null_mut;
use ricemath_blackhole_capi::*;

macro_rules! c_call {
    ($call:expr) => {{
        // SAFETY: tests provide live writable outputs or explicitly permitted null pointers.
        unsafe { $call }
    }};
}

#[test]
fn rounded_integer_forms_refuse_loss_and_keep_output() {
    let large = (1_i64 << 53) + 1;
    let mut out = -1.0;
    // SAFETY: out is writable and no detail is requested.
    assert_eq!(
        c_call!(rm_blackhole_kerr_gravitational_radius_i64(
            large,
            &raw mut out,
            null_mut()
        )),
        RM_BLACKHOLE_ERROR_OUT_OF_RANGE
    );
    assert_eq!(out, -1.0);
    for value in [
        RmRatio { num: large, den: 1 },
        RmRatio {
            num: -large,
            den: -1,
        },
        RmRatio { num: 1, den: 0 },
    ] {
        assert_eq!(
            c_call!(rm_blackhole_kerr_gravitational_radius_ratio(
                value,
                &raw mut out,
                null_mut()
            )),
            RM_BLACKHOLE_ERROR_OUT_OF_RANGE
        );
        assert_eq!(out, -1.0);
    }
    assert_eq!(
        c_call!(rm_blackhole_kerr_gravitational_radius_i64(
            i64::from(i32::MAX),
            &raw mut out,
            null_mut()
        )),
        0
    );
    let mut plain = 0.0;
    assert_eq!(
        c_call!(rm_blackhole_kerr_gravitational_radius(
            f64::from(i32::MAX),
            &raw mut plain,
            null_mut()
        )),
        0
    );
    assert_eq!(out, plain);
}

#[test]
fn f32_overflow_is_an_error_and_keeps_output() {
    let mut out = -1.0_f32;
    // SAFETY: out is writable and no detail is requested.
    assert_eq!(
        c_call!(rm_blackhole_accretion_eddington_luminosity_erg_s_f32(
            f32::MAX,
            &raw mut out,
            null_mut()
        )),
        RM_BLACKHOLE_ERROR_NOT_FINITE
    );
    assert_eq!(out, -1.0);
    assert_eq!(
        c_call!(rm_blackhole_kerr_gravitational_radius_f32(
            f32::INFINITY,
            &raw mut out,
            null_mut()
        )),
        RM_BLACKHOLE_ERROR_OUT_OF_RANGE
    );
    assert_eq!(out, -1.0);
}

#[test]
fn ratios_normalize_sign_and_reject_null_output() {
    let mut out = 0.0;
    // SAFETY: out is writable and null outputs are explicitly allowed as errors.
    assert_eq!(
        c_call!(rm_blackhole_kerr_horizon_radius_rg_ratio(
            RmRatio { num: 0, den: -3 },
            &raw mut out,
            null_mut()
        )),
        0
    );
    assert_eq!(out, 2.0);
    assert_eq!(
        c_call!(rm_blackhole_kerr_horizon_radius_rg_ratio(
            RmRatio { num: 0, den: 1 },
            null_mut(),
            null_mut()
        )),
        RM_BLACKHOLE_NULL_POINTER
    );
}
