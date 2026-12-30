//! The batch exports: one pointer for each input, one length, the results in a buffer of the caller.
//!
//! Each export is `status = rm_blackhole_batch_<name>(inputs..., len, out, out_len, detail)`. All input arrays
//! have `len` elements; `out` has room for `out_len` doubles. The result of element `i` has the bits of the
//! plain call for that element. A length error (or a null pointer) gives its status before any write, so the
//! outputs are unchanged. An element with an invalid input gets NaN; the call goes on with the other elements
//! and gives the status of the first such element, with its index in `detail->start`.
#![expect(
    clippy::multiple_unsafe_ops_per_block,
    reason = "one SAFETY comment covers the pointer reads of a call"
)]

use crate::{
    RM_BLACKHOLE_BAD_ARGUMENT, RM_BLACKHOLE_BUFFER_TOO_SMALL, RM_BLACKHOLE_OK, RmBlackholeDetail,
    RmBlackholeSettings, fail, guard, null, settings_ref, status_of_error,
};
use ricemath_blackhole::batch::{self, BatchError};

/// An input array of `len` doubles (a null pointer is allowed only for `len` 0).
///
/// # Safety
/// A non-null `ptr` must point to `len` readable doubles.
unsafe fn input<'a>(
    ptr: *const f64,
    len: usize,
    name: &'static str,
    detail: *mut RmBlackholeDetail,
) -> Result<&'a [f64], i32> {
    if len == 0 {
        return Ok(&[]);
    }
    if ptr.is_null() || (ptr as usize) % align_of::<f64>() != 0 {
        return Err(null(detail, name));
    }
    // SAFETY: not null and aligned (checked); the caller promises `len` readable doubles.
    Ok(unsafe { core::slice::from_raw_parts(ptr, len) })
}

/// The result array: `out_len` must be `len`; a smaller buffer is refused before any write.
///
/// # Safety
/// A non-null `ptr` must point to `out_len` writable doubles.
unsafe fn output<'a>(
    ptr: *mut f64,
    len: usize,
    out_len: usize,
    detail: *mut RmBlackholeDetail,
) -> Result<&'a mut [f64], i32> {
    if out_len < len {
        return Err(fail(
            detail,
            RM_BLACKHOLE_BUFFER_TOO_SMALL,
            "out",
            "the result buffer is shorter than the inputs",
            (0, 0, 0),
        ));
    }
    if out_len > len {
        return Err(fail(
            detail,
            RM_BLACKHOLE_BAD_ARGUMENT,
            "out",
            "the result buffer is longer than the inputs",
            (0, 0, 0),
        ));
    }
    if len == 0 {
        return Ok(&mut []);
    }
    if ptr.is_null() || (ptr as usize) % align_of::<f64>() != 0 {
        return Err(null(detail, "out"));
    }
    // SAFETY: not null and aligned (checked); the caller promises `out_len` writable doubles.
    Ok(unsafe { core::slice::from_raw_parts_mut(ptr, len) })
}

fn finish(r: Result<(), BatchError>, detail: *mut RmBlackholeDetail) -> i32 {
    match r {
        Ok(()) => RM_BLACKHOLE_OK,
        Err(BatchError::Element { index, error }) => {
            let status = status_of_error(error, detail);
            if !detail.is_null() {
                // SAFETY: the caller promises that a non-null `detail` is writable.
                unsafe {
                    (*detail).start = u32::try_from(index).unwrap_or(u32::MAX);
                    (*detail).end = (*detail).start.saturating_add(1);
                }
            }
            status
        }
        Err(_) => fail(
            detail,
            RM_BLACKHOLE_BAD_ARGUMENT,
            "out",
            "the lengths of the arrays differ",
            (0, 0, 0),
        ),
    }
}

macro_rules! batch1 {
    ($name:ident, $f:path, $doc:literal) => {
        #[doc = $doc]
        ///
        /// # Safety
        /// `spin` has `len` readable doubles; `out` has `out_len` writable doubles; `detail` is null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $name(
            spin: *const f64,
            len: usize,
            out: *mut f64,
            out_len: usize,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                // SAFETY: the caller promises valid pointers (see the function comment).
                let (a, o) = unsafe {
                    (
                        tri!(input(spin, len, "spin", detail)),
                        tri!(output(out, len, out_len, detail)),
                    )
                };
                finish($f(a, o), detail)
            })
        }
    };
}

batch1!(
    rm_blackhole_batch_horizon_radius_rg,
    batch::horizon_radius_rg_batch,
    "The batch call of `kerr::horizon_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).\nAn invalid element gets NaN and the first one gives its status, with its index in `detail->start`."
);
batch1!(
    rm_blackhole_batch_isco_radius_rg,
    batch::isco_radius_rg_batch,
    "The batch call of `kerr::isco_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).\nAn invalid element gets NaN and the first one gives its status, with its index in `detail->start`."
);
batch1!(
    rm_blackhole_batch_photon_orbit_radius_rg,
    batch::photon_orbit_radius_rg_batch,
    "The batch call of `kerr::photon_orbit_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).\nAn invalid element gets NaN and the first one gives its status, with its index in `detail->start`."
);
batch1!(
    rm_blackhole_batch_isco_efficiency,
    batch::isco_efficiency_batch,
    "The batch call of `kerr::isco_efficiency` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).\nAn invalid element gets NaN and the first one gives its status, with its index in `detail->start`."
);

/// The batch call of `kerr::orbital_frequency_hz_with` for `len` rows of `mass_msun`, `spin` and `radius_rg`,
/// with the settings block of the caller. Results go to `out` (`out_len` must equal `len`).
/// An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
///
/// # Safety
/// `settings` must hold settings; each input has `len` readable doubles; `out` has `out_len` writable
/// doubles; `detail` is null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_batch_orbital_frequency_hz_with(
    settings: *const RmBlackholeSettings,
    mass_msun: *const f64,
    spin: *const f64,
    radius_rg: *const f64,
    len: usize,
    out: *mut f64,
    out_len: usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let (s, m, a, r, o) = unsafe {
            (
                tri!(settings_ref(settings, detail)),
                tri!(input(mass_msun, len, "mass_msun", detail)),
                tri!(input(spin, len, "spin", detail)),
                tri!(input(radius_rg, len, "radius_rg", detail)),
                tri!(output(out, len, out_len, detail)),
            )
        };
        finish(batch::orbital_frequency_hz_batch(s, m, a, r, o), detail)
    })
}

/// The batch call of `gw::gw_frequency_hz_with` for `len` rows of `orbital_period_yr` and `redshift`,
/// with the settings block of the caller. Results go to `out` (`out_len` must equal `len`).
/// An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
///
/// # Safety
/// `settings` must hold settings; each input has `len` readable doubles; `out` has `out_len` writable
/// doubles; `detail` is null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_batch_gw_frequency_hz_with(
    settings: *const RmBlackholeSettings,
    orbital_period_yr: *const f64,
    redshift: *const f64,
    len: usize,
    out: *mut f64,
    out_len: usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let (s, p, z, o) = unsafe {
            (
                tri!(settings_ref(settings, detail)),
                tri!(input(orbital_period_yr, len, "orbital_period_yr", detail)),
                tri!(input(redshift, len, "redshift", detail)),
                tri!(output(out, len, out_len, detail)),
            )
        };
        finish(batch::gw_frequency_hz_batch(s, p, z, o), detail)
    })
}

/// The batch call of `gw::strain_amplitude_face_on_with` for `len` rows of `chirp_mass_msun`,
/// `gw_frequency_hz` and `distance_mpc`, with the settings block of the caller. Results go to `out`
/// (`out_len` must equal `len`). An invalid element gets NaN and the first one gives its status, with its
/// index in `detail->start`.
///
/// # Safety
/// `settings` must hold settings; each input has `len` readable doubles; `out` has `out_len` writable
/// doubles; `detail` is null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_batch_strain_amplitude_face_on_with(
    settings: *const RmBlackholeSettings,
    chirp_mass_msun: *const f64,
    gw_frequency_hz: *const f64,
    distance_mpc: *const f64,
    len: usize,
    out: *mut f64,
    out_len: usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let (s, m, f, d, o) = unsafe {
            (
                tri!(settings_ref(settings, detail)),
                tri!(input(chirp_mass_msun, len, "chirp_mass_msun", detail)),
                tri!(input(gw_frequency_hz, len, "gw_frequency_hz", detail)),
                tri!(input(distance_mpc, len, "distance_mpc", detail)),
                tri!(output(out, len, out_len, detail)),
            )
        };
        finish(batch::strain_amplitude_face_on_batch(s, m, f, d, o), detail)
    })
}
