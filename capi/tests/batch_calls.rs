//! The batch exports give the bits of the plain calls; a length error leaves the outputs unchanged;
//! four threads with their own settings blocks get the result of one thread.
#![expect(
    unsafe_code,
    reason = "the tests must call unsafe C exports with caller-owned buffers"
)]
#![expect(
    clippy::borrow_as_ptr,
    reason = "C exports receive pointers to live local inputs and output values"
)]
#![expect(
    clippy::cast_precision_loss,
    reason = "fixture enumeration converts bounded row numbers to floating-point inputs"
)]
#![expect(
    clippy::items_after_statements,
    reason = "the local helper belongs to the test that uses it"
)]
#![expect(
    clippy::multiple_unsafe_ops_per_block,
    reason = "each grouped C call uses the same live settings block and output buffers"
)]
#![expect(
    clippy::too_many_lines,
    reason = "the replay groups each exported form with its input and status assertions"
)]
#![expect(
    clippy::undocumented_unsafe_blocks,
    reason = "the grouped assertions use live caller-owned buffers described by the enclosing test"
)]

use core::ptr::{null, null_mut};
use ricemath_blackhole_capi::*;

struct Block(Vec<u128>);

impl Block {
    fn new(yaml: &str) -> Self {
        let mut size = 0usize;
        // SAFETY: valid local pointer.
        assert_eq!(unsafe { rm_blackhole_settings_size(&mut size) }, 0);
        let mut b = Block(vec![0; size.div_ceil(16)]);
        let p: *mut RmBlackholeSettings = b.0.as_mut_ptr().cast();
        let mut applied = 0usize;
        // SAFETY: the block has the size and a 16 byte alignment.
        unsafe {
            assert_eq!(rm_blackhole_settings_default(p, null_mut()), 0);
            assert_eq!(
                rm_blackhole_settings_apply_yaml(
                    p,
                    yaml.as_ptr(),
                    yaml.len(),
                    &mut applied,
                    null_mut()
                ),
                0
            );
        }
        b
    }
    fn ptr(&self) -> *const RmBlackholeSettings {
        self.0.as_ptr().cast()
    }
}

fn spins(n: usize) -> Vec<f64> {
    (0..n)
        .map(|i| -0.98 + 1.96 * (i as f64) / (n as f64))
        .collect()
}

#[test]
fn spin_batches_equal_plain_calls() {
    let a = spins(200);
    type Batch =
        unsafe extern "C" fn(*const f64, usize, *mut f64, usize, *mut RmBlackholeDetail) -> i32;
    type Plain = unsafe extern "C" fn(f64, *mut f64, *mut RmBlackholeDetail) -> i32;
    let rows: [(Batch, Plain); 4] = [
        (
            rm_blackhole_batch_horizon_radius_rg,
            rm_blackhole_kerr_horizon_radius_rg,
        ),
        (
            rm_blackhole_batch_isco_radius_rg,
            rm_blackhole_kerr_isco_radius_rg,
        ),
        (
            rm_blackhole_batch_photon_orbit_radius_rg,
            rm_blackhole_kerr_photon_orbit_radius_rg,
        ),
        (
            rm_blackhole_batch_isco_efficiency,
            rm_blackhole_kerr_isco_efficiency,
        ),
    ];
    for (batch, plain) in rows {
        let mut out = vec![0.0; a.len()];
        // SAFETY: valid buffers of the stated lengths.
        assert_eq!(
            unsafe { batch(a.as_ptr(), a.len(), out.as_mut_ptr(), out.len(), null_mut()) },
            0
        );
        for (x, y) in a.iter().zip(&out) {
            let mut one = 0.0;
            // SAFETY: valid locals.
            assert_eq!(unsafe { plain(*x, &mut one, null_mut()) }, 0);
            assert_eq!(one.to_bits(), y.to_bits());
        }
    }
}

#[test]
fn settings_batches_equal_plain_calls() {
    let b = Block::new("blackhole:\n  constants.julian_year: 3.15576e7\n");
    let n = 70;
    let m: Vec<f64> = (0..n).map(|i| 5.0 + i as f64).collect();
    let a = spins(n);
    let r: Vec<f64> = (0..n).map(|i| 7.0 + 0.5 * i as f64).collect();
    let mut out = vec![0.0; n];
    // SAFETY: valid buffers of the stated lengths.
    unsafe {
        assert_eq!(
            rm_blackhole_batch_orbital_frequency_hz_with(
                b.ptr(),
                m.as_ptr(),
                a.as_ptr(),
                r.as_ptr(),
                n,
                out.as_mut_ptr(),
                n,
                null_mut()
            ),
            0
        );
        for i in 0..n {
            let mut one = 0.0;
            assert_eq!(
                rm_blackhole_kerr_orbital_frequency_hz_with(
                    b.ptr(),
                    m[i],
                    a[i],
                    r[i],
                    &mut one,
                    null_mut()
                ),
                0
            );
            assert_eq!(one.to_bits(), out[i].to_bits());
        }
        let z: Vec<f64> = (0..n).map(|i| 0.01 * i as f64).collect();
        assert_eq!(
            rm_blackhole_batch_gw_frequency_hz_with(
                b.ptr(),
                m.as_ptr(),
                z.as_ptr(),
                n,
                out.as_mut_ptr(),
                n,
                null_mut()
            ),
            0
        );
        for i in 0..n {
            let mut one = 0.0;
            assert_eq!(
                rm_blackhole_gw_gw_frequency_hz_with(b.ptr(), m[i], z[i], &mut one, null_mut()),
                0
            );
            assert_eq!(one.to_bits(), out[i].to_bits());
        }
        let f: Vec<f64> = (0..n).map(|i| 1e-8 * (1.0 + i as f64)).collect();
        let d: Vec<f64> = (0..n).map(|i| 100.0 + i as f64).collect();
        assert_eq!(
            rm_blackhole_batch_strain_amplitude_face_on_with(
                b.ptr(),
                m.as_ptr(),
                f.as_ptr(),
                d.as_ptr(),
                n,
                out.as_mut_ptr(),
                n,
                null_mut()
            ),
            0
        );
        for i in 0..n {
            let mut one = 0.0;
            assert_eq!(
                rm_blackhole_gw_strain_amplitude_face_on_with(
                    b.ptr(),
                    m[i],
                    f[i],
                    d[i],
                    &mut one,
                    null_mut()
                ),
                0
            );
            assert_eq!(one.to_bits(), out[i].to_bits());
        }
    }
}

#[test]
fn length_error_and_null_leave_outputs_unchanged() {
    let a = [0.1, 0.2, 0.3];
    let mut out = [7.0; 3];
    let mut d = RmBlackholeDetail {
        kind: 0,
        argument: null(),
        argument_len: 0,
        reason: null(),
        reason_len: 0,
        line: 0,
        start: 0,
        end: 0,
    };
    // SAFETY: valid buffers; the lengths are wrong on purpose.
    unsafe {
        assert_eq!(
            rm_blackhole_batch_isco_radius_rg(a.as_ptr(), 3, out.as_mut_ptr(), 2, &mut d),
            RM_BLACKHOLE_BUFFER_TOO_SMALL
        );
        assert_eq!(d.kind, RM_BLACKHOLE_BUFFER_TOO_SMALL);
        assert_eq!(
            rm_blackhole_batch_isco_radius_rg(a.as_ptr(), 2, out.as_mut_ptr(), 3, null_mut()),
            RM_BLACKHOLE_BAD_ARGUMENT
        );
        assert_eq!(
            rm_blackhole_batch_isco_radius_rg(null(), 3, out.as_mut_ptr(), 3, null_mut()),
            RM_BLACKHOLE_NULL_POINTER
        );
        assert_eq!(
            rm_blackhole_batch_isco_radius_rg(a.as_ptr(), 3, null_mut(), 3, null_mut()),
            RM_BLACKHOLE_NULL_POINTER
        );
        // length 0 is a success and writes nothing
        assert_eq!(
            rm_blackhole_batch_isco_radius_rg(null(), 0, null_mut(), 0, null_mut()),
            0
        );
    }
    assert_eq!(out, [7.0; 3]);
}

#[test]
fn bad_element_gives_nan_status_and_index() {
    let a = [0.0, 0.5, 2.0, 0.1];
    let mut out = [0.0; 4];
    let mut d = RmBlackholeDetail {
        kind: 0,
        argument: null(),
        argument_len: 0,
        reason: null(),
        reason_len: 0,
        line: 0,
        start: 0,
        end: 0,
    };
    // SAFETY: valid buffers.
    let st =
        unsafe { rm_blackhole_batch_horizon_radius_rg(a.as_ptr(), 4, out.as_mut_ptr(), 4, &mut d) };
    assert_eq!(st, RM_BLACKHOLE_ERROR_OUT_OF_RANGE);
    assert_eq!((d.start, d.end), (2, 3));
    assert_eq!(out[0], 2.0);
    assert!(out[2].is_nan());
    assert!(out[3].is_finite());
}

#[test]
fn four_threads_with_own_settings_give_the_single_thread_result() {
    let n = 5000;
    let run = |year: &str| -> Vec<u64> {
        let b = Block::new(&format!("blackhole:\n  constants.julian_year: {year}\n"));
        let p: Vec<f64> = (0..n).map(|i| 0.5 + 0.001 * i as f64).collect();
        let z: Vec<f64> = (0..n).map(|i| 0.0001 * i as f64).collect();
        let mut out = vec![0.0; n];
        // SAFETY: valid buffers of the stated lengths.
        let st = unsafe {
            rm_blackhole_batch_gw_frequency_hz_with(
                b.ptr(),
                p.as_ptr(),
                z.as_ptr(),
                n,
                out.as_mut_ptr(),
                n,
                null_mut(),
            )
        };
        assert_eq!(st, 0);
        out.iter().map(|x| x.to_bits()).collect()
    };
    let years = ["3.15576e7", "3.1536e7", "3.1557e7", "3.156e7"];
    let single: Vec<Vec<u64>> = years.iter().map(|y| run(y)).collect();
    let threaded: Vec<Vec<u64>> = std::thread::scope(|s| {
        let hs: Vec<_> = years.iter().map(|y| s.spawn(move || run(y))).collect();
        hs.into_iter().map(|h| h.join().unwrap()).collect()
    });
    assert_eq!(single, threaded);
    assert_ne!(single[0], single[1]);
}
