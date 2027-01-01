//! Host tests of the wasm crate: the memory rules, the settings calls and the calls against the Rust
//! functions. The exports are plain Rust functions, so they run on the host. `tools/wasm_replay.mjs`
//! replays the reference files against the built .wasm file.

use ricemath_blackhole::kerr;
use ricemath_blackhole_wasm::*;
use std::collections::HashSet;

/// A block with the doubles `vals` (the test writes through the pointer that `rmw_alloc` gave).
fn put(vals: &[f64]) -> usize {
    let p = rmw_alloc(8 * vals.len().max(1));
    assert_ne!(p, 0);
    for (i, v) in vals.iter().enumerate() {
        // SAFETY: the block has room for `vals.len()` doubles and is 16-byte aligned.
        let element = unsafe { core::ptr::with_exposed_provenance_mut::<f64>(p).add(i) };
        // SAFETY: element points to the current double inside the live block.
        unsafe { element.write(*v) };
    }
    p
}

fn get(p: usize, i: usize) -> f64 {
    // SAFETY: the tests read only inside a live block of doubles.
    let element = unsafe { core::ptr::with_exposed_provenance::<f64>(p).add(i) };
    // SAFETY: element points to the requested double inside a live block.
    unsafe { element.read() }
}

#[test]
fn block_is_given_and_taken_back() {
    let p = rmw_alloc(32);
    assert_ne!(p, 0);
    assert_eq!(p % 16, 0);
    assert_eq!(rmw_free(p, 16), RMW_BAD_ARGUMENT, "wrong length");
    assert_eq!(
        rmw_free(p + 8, 24),
        RMW_BAD_ARGUMENT,
        "pointer inside the block"
    );
    assert_eq!(rmw_free(p, 32), RMW_OK);
    assert_eq!(rmw_free(p, 32), RMW_BAD_ARGUMENT, "second free");
    assert_eq!(rmw_alloc(0), 0);
    assert_eq!(rmw_alloc(usize::MAX), 0);
    assert_eq!(rmw_free(0, 0), RMW_BAD_ARGUMENT);
}

#[test]
fn plain_with_and_u_calls_have_the_bits_of_rust() {
    let want = kerr::isco_radius_rg(0.5).unwrap();
    let out = put(&[7.0]);
    assert_eq!(rmw_kerr_isco_radius_rg(0.5, out), RMW_OK);
    assert_eq!(get(out, 0).to_bits(), want.to_bits());
    let h = rmw_settings_new();
    let out2 = put(&[7.0]);
    assert_eq!(rmw_kerr_gravitational_radius_with(h, 10.0, out2), RMW_OK);
    let want2 = kerr::gravitational_radius(10.0).unwrap();
    assert_eq!(get(out2, 0).to_bits(), want2.to_bits());
    let (v, sd, o) = (put(&[0.5]), put(&[0.01]), put(&[0.0; 3]));
    assert_eq!(rmw_kerr_isco_radius_rg_u(v, sd, o), RMW_OK);
    assert_eq!(get(o, 0).to_bits(), want.to_bits());
    assert!(get(o, 1) > 0.0);
    let bad_sd = put(&[-1.0]);
    assert_eq!(
        rmw_kerr_isco_radius_rg_u(v, bad_sd, o),
        RMW_UNCERTAIN_BAD_STD_DEV
    );
}

#[test]
fn wrong_pointers_and_lengths_give_a_status_and_leave_the_output() {
    let out = put(&[7.0]);
    assert_eq!(rmw_kerr_isco_radius_rg(0.5, 0), RMW_NULL_POINTER);
    assert_eq!(
        rmw_kerr_isco_radius_rg(0.5, out + 4),
        RMW_BAD_ARGUMENT,
        "reaches past the block"
    );
    assert_eq!(
        rmw_kerr_isco_radius_rg(0.5, usize::MAX - 2),
        RMW_BAD_ARGUMENT,
        "address overflow"
    );
    assert_eq!(rmw_kerr_isco_radius_rg(2.0, out), RMW_ERROR_OUT_OF_RANGE);
    assert_eq!(get(out, 0), 7.0, "unchanged after an error");
    let spin = put(&[0.1, 0.2]);
    let res = put(&[0.0; 2]);
    assert_eq!(
        rmw_batch_isco_radius_rg(spin, 3, res, 3, 0),
        RMW_BAD_ARGUMENT,
        "length past the block"
    );
    assert_eq!(
        rmw_batch_isco_radius_rg(spin, 2, res, 1, 0),
        RMW_BUFFER_TOO_SMALL
    );
    assert_eq!(rmw_batch_isco_radius_rg(spin, 2, res, 2, 0), RMW_OK);
    assert_eq!(
        get(res, 1).to_bits(),
        kerr::isco_radius_rg(0.2).unwrap().to_bits()
    );
    assert_eq!(rmw_free(out, 8), RMW_OK);
    assert_eq!(
        rmw_kerr_isco_radius_rg(0.5, out),
        RMW_BAD_ARGUMENT,
        "freed block"
    );
}

#[test]
fn settings_handles_and_config_text() {
    let h = rmw_settings_new();
    assert_ne!(h, 0);
    let text = b"blackhole:\n  constants.speed_of_light: 3e8\n";
    let t = rmw_alloc(text.len());
    // SAFETY: the block has `text.len()` bytes.
    unsafe {
        core::ptr::copy_nonoverlapping(
            text.as_ptr(),
            core::ptr::with_exposed_provenance_mut::<u8>(t),
            text.len(),
        );
    };
    let applied = rmw_alloc(4);
    let detail = rmw_alloc(12);
    assert_eq!(
        rmw_settings_apply_yaml(h, t, text.len(), applied, detail),
        RMW_OK
    );
    assert_eq!(
        rmw_settings_apply_yaml(h, t, text.len() + 1, applied, 0),
        RMW_BAD_ARGUMENT
    );
    assert_eq!(
        rmw_settings_apply_yaml(h + 100, t, 1, applied, 0),
        RMW_BAD_ARGUMENT
    );
    let key = b"constants.speed_of_light";
    let k = rmw_alloc(key.len());
    // SAFETY: the block has `key.len()` bytes.
    unsafe {
        core::ptr::copy_nonoverlapping(
            key.as_ptr(),
            core::ptr::with_exposed_provenance_mut::<u8>(k),
            key.len(),
        );
    };
    let out = put(&[0.0; 2]);
    assert_eq!(rmw_settings_get(h, k, key.len(), out), RMW_OK);
    assert_eq!(get(out, 0), 3e8);
    assert_eq!(rmw_settings_validate(h, 0), RMW_OK);
    let cap = rmw_alloc(8);
    let needed = rmw_alloc(8);
    assert_eq!(rmw_settings_yaml(h, cap, 8, needed), RMW_BUFFER_TOO_SMALL);
    assert_eq!(rmw_settings_free(h), RMW_OK);
    assert_eq!(rmw_settings_free(h), RMW_BAD_ARGUMENT);
    assert_eq!(
        rmw_settings_get(h, k, key.len(), out),
        RMW_BAD_ARGUMENT,
        "freed handle"
    );
}

#[test]
fn tables_have_unique_names_and_the_bits_of_rust() {
    let names: HashSet<_> = NATIVE_PLAIN.iter().map(|(n, _, _)| *n).collect();
    assert_eq!(names.len(), NATIVE_PLAIN.len());
    assert!(NATIVE_PLAIN.len() > 40);
    assert!(NATIVE_U.len() > 40);
    let (_, arity, call) = NATIVE_PLAIN
        .iter()
        .find(|(n, _, _)| *n == "kerr_isco_radius_rg")
        .unwrap();
    assert_eq!(*arity, 1);
    assert_eq!(
        call(&[0.5]).unwrap().to_bits(),
        kerr::isco_radius_rg(0.5).unwrap().to_bits()
    );
}

#[test]
fn propagate_has_the_bits_of_rust_with_and_without_correlation() {
    let (v, sd, grad, out) = (
        put(&[0.5, 8.0]),
        put(&[0.01, 0.1]),
        put(&[0.0; 2]),
        put(&[0.0; 3]),
    );
    let corr = put(&[1.0, 0.3, 0.3, 1.0]);
    let none = kerr::orbit_specific_energy_propagate(&[0.5, 8.0], &[0.01, 0.1], None).unwrap();
    assert_eq!(
        rmw_kerr_orbit_specific_energy_propagate(v, sd, 0, grad, out),
        RMW_OK
    );
    assert_eq!(get(out, 0).to_bits(), none.output.value.to_bits());
    assert_eq!(get(out, 1).to_bits(), none.output.std_dev.to_bits());
    assert_eq!(get(grad, 1).to_bits(), none.gradient[1].to_bits());
    let m = [[1.0, 0.3], [0.3, 1.0]];
    let with = kerr::orbit_specific_energy_propagate(&[0.5, 8.0], &[0.01, 0.1], Some(&m)).unwrap();
    assert_eq!(
        rmw_kerr_orbit_specific_energy_propagate(v, sd, corr, grad, out),
        RMW_OK
    );
    assert_eq!(get(out, 1).to_bits(), with.output.std_dev.to_bits());
    let short = put(&[1.0]);
    assert_eq!(
        rmw_kerr_orbit_specific_energy_propagate(v, sd, short, grad, out),
        RMW_BAD_ARGUMENT
    );
}

#[test]
fn number_forms_check_outputs_and_preserve_them_after_errors() {
    let sentinel = f64::MAX;
    let out = put(&[sentinel]);
    assert_eq!(rmw_kerr_horizon_radius_rg_ratio(1, 2, 0), RMW_NULL_POINTER);
    assert_eq!(
        rmw_kerr_horizon_radius_rg_ratio(1, 2, out + 4),
        RMW_BAD_ARGUMENT
    );
    for (num, den) in [(1, 0), (2, 1), ((1_i64 << 53) + 1, 1)] {
        assert_eq!(
            rmw_kerr_horizon_radius_rg_ratio(num, den, out),
            RMW_ERROR_OUT_OF_RANGE
        );
        assert_eq!(get(out, 0).to_bits(), sentinel.to_bits());
    }
    assert_eq!(
        rmw_kerr_gravitational_radius_i64((1_i64 << 53) + 1, out),
        RMW_ERROR_OUT_OF_RANGE
    );
    assert_eq!(get(out, 0).to_bits(), sentinel.to_bits());
    assert_eq!(
        rmw_kerr_gravitational_radius_f32(f32::MAX, out),
        RMW_ERROR_NOT_FINITE
    );
    assert_eq!(get(out, 0).to_bits(), sentinel.to_bits());
    assert_eq!(rmw_kerr_horizon_radius_rg_f32(0.5, out), RMW_OK);
    assert_eq!(
        get(out, 0).to_bits(),
        f64::from(kerr::horizon_radius_rg_f32(0.5).unwrap()).to_bits()
    );
    assert_eq!(rmw_kerr_horizon_radius_rg_ratio(-1, -2, out), RMW_OK);
    assert_eq!(
        get(out, 0).to_bits(),
        kerr::horizon_radius_rg_ratio((1_i64, 2_i64))
            .unwrap()
            .to_bits()
    );
    let settings = rmw_settings_new();
    assert_eq!(
        rmw_kerr_gravitational_radius_with_ratio(settings, 1, 2, out),
        RMW_OK
    );
    let before_error = get(out, 0).to_bits();
    assert_eq!(
        rmw_kerr_gravitational_radius_with_ratio(0, 1, 2, out),
        RMW_BAD_ARGUMENT
    );
    assert_eq!(get(out, 0).to_bits(), before_error);
    assert_eq!(rmw_settings_free(settings), RMW_OK);
    assert_eq!(rmw_free(out, 8), RMW_OK);
}
