//! The calls with uncertainty: the `_u` form (one measured number for each input) and the `_propagate`
//! form (values, standard deviations and an optional correlation matrix, with the gradient in a caller
//! buffer). The exports come from the table `uncertain_forms!` (`capi/src/uncertain_table.rs`), which
//! `tools/list_uncertain_forms.py` writes from the public forms of the crate. The crate has no `_budget`
//! function; the struct `RmBlackholeBudget` and its conversion are ready for the first one.
//!
//! A warning is a field of the result. An output that is not available gives
//! `RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE`, with the reason in the detail struct.



use super::{
    RmBlackholeDetail, RmBlackholeMeasured, RmBlackholeSettings, RmBlackholeUncertain, guard,
    mode_by_key, put, settings_ref, status_of_uncertain_error, uncertain_to_c,
};
use core::ptr::null;
use ricemath_blackhole::{Measured, UncertainError};

/// A measured number of the caller; a standard deviation that is not valid gives its own status, with the
/// name of the input in the detail.
fn measured(
    m: RmBlackholeMeasured,
    name: &'static str,
    detail: *mut RmBlackholeDetail,
) -> Result<Measured<f64>, i32> {
    Measured::new(m.value, m.std_dev)
        .map_err(|_| status_of_uncertain_error(UncertainError::BadStdDev { input: name }, detail))
}

/// One row of the table: the names of a pair of forms.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct UncertainForm {
    /// The module of the crate.
    pub module: &'static str,
    /// The name of the plain function of the crate.
    pub plain: &'static str,
    /// The name of the `_u` function of the crate.
    pub u: &'static str,
    /// The name of the `_propagate` function of the crate.
    pub propagate: &'static str,
    /// The name of the C export of the `_u` form.
    pub c_u: &'static str,
    /// The name of the C export of the `_propagate` form.
    pub c_propagate: &'static str,
    /// True when the forms take the settings block.
    pub settings: bool,
    /// The number of inputs.
    pub inputs: usize,
}

/// The `_u` export of one function.
macro_rules! u_export {
    (settings, $m:ident, $u:ident, $cu:ident, ($($a:ident),+)) => {
        /// The `_u` form of a function of the crate: one measured number for each input.
        ///
        /// # Safety
        /// `settings` (when it is an argument) holds settings; `out` and `detail` must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $cu(
            settings: *const RmBlackholeSettings,
            $($a: RmBlackholeMeasured,)+
            out: *mut RmBlackholeUncertain,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                // SAFETY: the caller promises valid pointers (see the doc of the header).
                let s = tri!(unsafe { settings_ref(settings, detail) });
                if out.is_null() {
                    return null(detail, "out");
                }
                $(let $a = tri!(measured($a, stringify!($a), detail));)+
                match ricemath_blackhole::$m::$u(s, $($a),+) {
                    Ok(v) => put(out, uncertain_to_c(v), detail, "out"),
                    Err(e) => status_of_uncertain_error(e, detail),
                }
            })
        }
    };
    (nosettings, $m:ident, $u:ident, $cu:ident, ($($a:ident),+)) => {
        /// The `_u` form of a function of the crate: one measured number for each input.
        ///
        /// # Safety
        /// `settings` (when it is an argument) holds settings; `out` and `detail` must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $cu(
            $($a: RmBlackholeMeasured,)+
            out: *mut RmBlackholeUncertain,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                if out.is_null() {
                    return null(detail, "out");
                }
                $(let $a = tri!(measured($a, stringify!($a), detail));)+
                match ricemath_blackhole::$m::$u($($a),+) {
                    Ok(v) => put(out, uncertain_to_c(v), detail, "out"),
                    Err(e) => status_of_uncertain_error(e, detail),
                }
            })
        }
    };
}

/// The checks and the writes of a `_propagate` export; `$call` gives the result of the Rust call.
macro_rules! propagate_body {
    ($n:literal, $values:ident, $std_devs:ident, $correlation:ident, $gradient:ident, $out:ident,
     $detail:ident, |$v:ident, $s:ident, $c:ident| $call:expr) => {{
        if $values.is_null() {
            return null($detail, "values");
        }
        if $std_devs.is_null() {
            return null($detail, "std_devs");
        }
        if $gradient.is_null() {
            return null($detail, "gradient");
        }
        if $out.is_null() {
            return null($detail, "out");
        }
        // SAFETY: not null; the caller promises `$n` readable doubles (the layout of `[f64; $n]`).
        let $v = unsafe { &*$values.cast::<[f64; $n]>() };
        // SAFETY: as above.
        let $s = unsafe { &*$std_devs.cast::<[f64; $n]>() };
        let $c = if $correlation.is_null() {
            None
        } else {
            // SAFETY: not null; the caller promises `$n * $n` readable doubles, row by row.
            Some(unsafe { &*$correlation.cast::<[[f64; $n]; $n]>() })
        };
        match $call {
            Ok(p) => {
                // SAFETY: not null; the caller promises `$n` writable doubles.
                unsafe { $gradient.cast::<[f64; $n]>().write(p.gradient) };
                put($out, uncertain_to_c(p.output), $detail, "out")
            }
            Err(e) => status_of_uncertain_error(e, $detail),
        }
    }};
}

/// The `_propagate` export of one function.
macro_rules! propagate_export {
    (settings, $m:ident, $p:ident, $cp:ident, $n:literal) => {
        /// The `_propagate` form of a function of the crate.
        ///
        /// # Safety
        /// `settings` (when it is an argument) holds settings; `values` and `std_devs` have one readable
        /// double for each input; `correlation` is null or has the square of that; `gradient` has one
        /// writable double for each input; `out` and `detail` must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $cp(
            settings: *const RmBlackholeSettings,
            values: *const f64,
            std_devs: *const f64,
            correlation: *const f64,
            gradient: *mut f64,
            out: *mut RmBlackholeUncertain,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                // SAFETY: the caller promises valid pointers (see the doc of the header).
                let st = tri!(unsafe { settings_ref(settings, detail) });
                propagate_body!(
                    $n,
                    values,
                    std_devs,
                    correlation,
                    gradient,
                    out,
                    detail,
                    |v, s, c| ricemath_blackhole::$m::$p(st, v, s, c)
                )
            })
        }
    };
    (nosettings, $m:ident, $p:ident, $cp:ident, $n:literal) => {
        /// The `_propagate` form of a function of the crate.
        ///
        /// # Safety
        /// `settings` (when it is an argument) holds settings; `values` and `std_devs` have one readable
        /// double for each input; `correlation` is null or has the square of that; `gradient` has one
        /// writable double for each input; `out` and `detail` must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $cp(
            values: *const f64,
            std_devs: *const f64,
            correlation: *const f64,
            gradient: *mut f64,
            out: *mut RmBlackholeUncertain,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                propagate_body!(
                    $n,
                    values,
                    std_devs,
                    correlation,
                    gradient,
                    out,
                    detail,
                    |v, s, c| ricemath_blackhole::$m::$p(v, s, c)
                )
            })
        }
    };
}

/// Makes the exports and the list `UNCERTAIN_FORMS` from the rows of the table.
macro_rules! define_forms {
    ($(($m:ident, $base:ident, $u:ident, $p:ident, $cu:ident, $cp:ident, $s:ident, $n:literal, ($($a:ident),+)),)+) => {
        $(
            u_export!($s, $m, $u, $cu, ($($a),+));
            propagate_export!($s, $m, $p, $cp, $n);
        )+

        /// The forms of the table, in the order of the table.
        pub const UNCERTAIN_FORMS: &[UncertainForm] = &[
            $(UncertainForm {
                module: stringify!($m),
                plain: stringify!($base),
                u: stringify!($u),
                propagate: stringify!($p),
                c_u: stringify!($cu),
                c_propagate: stringify!($cp),
                settings: matches!(stringify!($s).as_bytes(), b"settings"),
                inputs: $n,
            },)+
        ];
    };
}

uncertain_forms!(define_forms);

// The forms of the quasinormal modes take the mode as a calibration set by its key, so they are not in the
// table.

/// The `_u` form of `remnant::qnm_frequency_hz` with the settings block of the caller. The mode is a
/// calibration set by its key (a text: pointer and length). The result goes to `out`; after an error `out`
/// is unchanged.
///
/// # Safety
/// `settings` holds settings; `mode_key` has `mode_key_len` readable bytes; `out` and `detail` must be null
/// or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_frequency_hz_u(
    settings: *const RmBlackholeSettings,
    mode_key: *const u8,
    mode_key_len: usize,
    mass_final_msun: RmBlackholeMeasured,
    spin_final: RmBlackholeMeasured,
    out: *mut RmBlackholeUncertain,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let st = tri!(unsafe { settings_ref(settings, detail) });
        // SAFETY: as above.
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        if out.is_null() {
            return null(detail, "out");
        }
        let m = tri!(measured(mass_final_msun, "mass_final_msun", detail));
        let a = tri!(measured(spin_final, "spin_final", detail));
        match ricemath_blackhole::remnant::qnm_frequency_hz_u(st, &mode, m, a) {
            Ok(v) => put(out, uncertain_to_c(v), detail, "out"),
            Err(e) => status_of_uncertain_error(e, detail),
        }
    })
}

/// The `_propagate` form of `remnant::qnm_frequency_hz`: two values, two standard deviations, an optional
/// 2 by 2 correlation matrix (row by row, null for none) and a buffer of 2 doubles for the gradient.
///
/// # Safety
/// `settings` holds settings; `mode_key` has `mode_key_len` readable bytes; `values` and `std_devs` have 2
/// readable doubles; `correlation` is null or has 4; `gradient` has 2 writable doubles; `out` and `detail`
/// must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_frequency_hz_propagate(
    settings: *const RmBlackholeSettings,
    mode_key: *const u8,
    mode_key_len: usize,
    values: *const f64,
    std_devs: *const f64,
    correlation: *const f64,
    gradient: *mut f64,
    out: *mut RmBlackholeUncertain,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let st = tri!(unsafe { settings_ref(settings, detail) });
        // SAFETY: as above.
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        propagate_body!(
            2,
            values,
            std_devs,
            correlation,
            gradient,
            out,
            detail,
            |v, s, c| {
                ricemath_blackhole::remnant::qnm_frequency_hz_propagate(st, &mode, v, s, c)
            }
        )
    })
}

/// The `_u` form of `remnant::qnm_quality_factor` (the mode is a calibration set by its key).
///
/// # Safety
/// `mode_key` has `mode_key_len` readable bytes; `out` and `detail` must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_quality_factor_u(
    mode_key: *const u8,
    mode_key_len: usize,
    spin_final: RmBlackholeMeasured,
    out: *mut RmBlackholeUncertain,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        if out.is_null() {
            return null(detail, "out");
        }
        let a = tri!(measured(spin_final, "spin_final", detail));
        match ricemath_blackhole::remnant::qnm_quality_factor_u(&mode, a) {
            Ok(v) => put(out, uncertain_to_c(v), detail, "out"),
            Err(e) => status_of_uncertain_error(e, detail),
        }
    })
}

/// The `_propagate` form of `remnant::qnm_quality_factor`: one value, one standard deviation, an optional
/// 1 by 1 correlation matrix (null for none) and a buffer of 1 double for the gradient.
///
/// # Safety
/// `mode_key` has `mode_key_len` readable bytes; `values` and `std_devs` have 1 readable double;
/// `correlation` is null or has 1; `gradient` has 1 writable double; `out` and `detail` must be null or
/// writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_quality_factor_propagate(
    mode_key: *const u8,
    mode_key_len: usize,
    values: *const f64,
    std_devs: *const f64,
    correlation: *const f64,
    gradient: *mut f64,
    out: *mut RmBlackholeUncertain,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        propagate_body!(
            1,
            values,
            std_devs,
            correlation,
            gradient,
            out,
            detail,
            |v, s, c| { ricemath_blackhole::remnant::qnm_quality_factor_propagate(&mode, v, s, c) }
        )
    })
}
