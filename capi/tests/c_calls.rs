//! Each case of `spec/config_cases.tsv` through the C calls gives the result of the Rust calls.
//! Also: each null pointer gives its status; after an error the outputs are unchanged.
// The tests call the exports as a C caller does.
#![expect(
    unsafe_code,
    reason = "the tests must call unsafe C exports to verify the raw-pointer boundary with caller-owned buffers"
)]

#[macro_use]
mod support;

use core::ptr::{null, null_mut};
use ricemath_blackhole::Settings;
use ricemath_blackhole_capi::*;

/// A block of the caller (16 byte alignment, big enough; the size is checked).
struct Block(Vec<u128>);

impl Block {
    fn new() -> Self {
        let (mut size, mut align) = (0usize, 0usize);
        // SAFETY: the pointers are valid locals.
        {
            assert_eq!(c_call!(rm_blackhole_settings_size(&raw mut size)), 0);
            assert_eq!(c_call!(rm_blackhole_settings_align(&raw mut align)), 0);
        }
        assert!(align <= 16);
        let mut b = Block(vec![0; size.div_ceil(16)]);
        // SAFETY: the block has the size and a sufficient alignment.
        assert_eq!(
            c_call!(rm_blackhole_settings_default(b.ptr(), null_mut())),
            0
        );
        b
    }
    fn ptr(&mut self) -> *mut RmBlackholeSettings {
        self.0.as_mut_ptr().cast()
    }
    fn get(&mut self, key: &str) -> RmBlackholeMeasured {
        let mut m = RmBlackholeMeasured {
            value: -1.0,
            std_dev: -1.0,
        };
        // SAFETY: valid block, key and out.
        let st = c_call!(rm_blackhole_settings_get(
            self.ptr(),
            key.as_ptr(),
            key.len(),
            &raw mut m,
            null_mut()
        ));
        assert_eq!(st, 0, "{key}");
        m
    }
}

fn unescape(t: &str) -> String {
    t.replace("\\n", "\n")
        .replace("\\r", "\r")
        .replace("\\t", "\t")
}

fn code(kind: &str) -> Result<i32, String> {
    Ok(match kind {
        "UnknownKey" => RM_BLACKHOLE_CONFIG_UNKNOWN_KEY,
        "UnknownSet" => RM_BLACKHOLE_CONFIG_UNKNOWN_SET,
        "BadNumber" => RM_BLACKHOLE_CONFIG_BAD_NUMBER,
        "OutOfRange" => RM_BLACKHOLE_CONFIG_OUT_OF_RANGE,
        "NegativeStdDev" => RM_BLACKHOLE_CONFIG_NEGATIVE_STD_DEV,
        "BadSyntax" => RM_BLACKHOLE_CONFIG_BAD_SYNTAX,
        "TooDeep" => RM_BLACKHOLE_CONFIG_TOO_DEEP,
        "DuplicateKey" => RM_BLACKHOLE_CONFIG_DUPLICATE_KEY,
        "DuplicateSection" => RM_BLACKHOLE_CONFIG_DUPLICATE_SECTION,
        "NotSupported" => RM_BLACKHOLE_CONFIG_NOT_SUPPORTED,
        other => return Err(format!("unknown fixture status {other}")),
    })
}

fn empty_detail() -> RmBlackholeDetail {
    RmBlackholeDetail {
        kind: -1,
        argument: null(),
        argument_len: 0,
        reason: null(),
        reason_len: 0,
        line: 99,
        start: 99,
        end: 99,
    }
}

#[test]
fn config_cases_give_the_same_result_through_c() {
    let path = concat!(env!("CARGO_MANIFEST_DIR"), "/../spec/config_cases.tsv");
    let file = std::fs::read_to_string(path).unwrap();
    let mut count = 0;
    for l in file
        .lines()
        .filter(|l| !l.starts_with('#') && !l.is_empty())
    {
        let c: Vec<&str> = l.split('\t').collect();
        let (id, form, text, expect) = (c[0], c[1], unescape(c[2]), c[3]);
        let checks = c.get(4).copied().unwrap_or("");
        let mut b = Block::new();
        let mut applied = usize::MAX;
        let mut d = empty_detail();
        // SAFETY: valid block, text, out and detail.
        let st = {
            if form == "yaml" {
                c_call!(rm_blackhole_settings_apply_yaml(
                    b.ptr(),
                    text.as_ptr(),
                    text.len(),
                    &raw mut applied,
                    &raw mut d,
                ))
            } else {
                c_call!(rm_blackhole_settings_apply_env_text(
                    b.ptr(),
                    text.as_ptr(),
                    text.len(),
                    &raw mut applied,
                    &raw mut d,
                ))
            }
        };
        let words: Vec<&str> = expect.split(' ').collect();
        if words[0] == "ok" {
            assert_eq!(st, 0, "{id}");
            assert_eq!(applied, words[1].parse::<usize>().unwrap(), "{id}");
        } else {
            assert_eq!(st, code(words[1]).unwrap(), "{id}");
            assert_eq!(d.kind, st, "{id}");
            assert_eq!(d.line, words[2].parse::<u32>().unwrap(), "{id}");
            assert_eq!(applied, usize::MAX, "{id}: output changed by an error");
        }
        for pair in checks.split(';').filter(|p| !p.is_empty()) {
            let (key, vs) = pair.split_once('=').unwrap();
            let (v, sd) = vs.split_once(' ').unwrap();
            let got = b.get(key);
            assert_eq!(got.value, v.parse::<f64>().unwrap(), "{id} {key}");
            assert_eq!(got.std_dev, sd.parse::<f64>().unwrap(), "{id} {key} sd");
        }
        count += 1;
    }
    assert_eq!(count, 41);
}

#[test]
fn rust_and_c_agree_on_the_error_range() {
    let text = "blackhole:\n  constants.gravity: 1\n";
    let e = Settings::default().apply_yaml(text).unwrap_err();
    let mut b = Block::new();
    let mut d = empty_detail();
    let mut n = 0usize;
    // SAFETY: valid pointers.
    let st = c_call!(rm_blackhole_settings_apply_yaml(
        b.ptr(),
        text.as_ptr(),
        text.len(),
        &raw mut n,
        &raw mut d
    ));
    assert_eq!(st, status_of_config_kind(e.kind));
    assert_eq!((d.line, d.start, d.end), (e.line, e.start, e.end));
    // SAFETY: the reason is a static text of the given length.
    let reason = unsafe { core::slice::from_raw_parts(d.reason, d.reason_len) };
    assert_eq!(reason, e.kind.text().as_bytes());
}

#[test]
fn set_fraction_and_named_match_rust() {
    let mut b = Block::new();
    let mut r = Settings::DEFAULT;
    let k = "constants.gravitational_constant";
    assert_eq!(
        c_call!(rm_blackhole_settings_set(
            b.ptr(),
            k.as_ptr(),
            k.len(),
            6.7e-11,
            1e-14,
            null_mut()
        )),
        0
    );
    r.set(
        k,
        ricemath_blackhole::Measured::new(6.7e-11, 1e-14).unwrap(),
    )
    .unwrap();
    assert_eq!(
        c_call!(rm_blackhole_settings_set_fraction(
            b.ptr(),
            k.as_ptr(),
            k.len(),
            1,
            3,
            null_mut()
        )),
        0
    );
    r.set_fraction(k, 1, 3).unwrap();
    let (c, s) = ("constants", "codata2022_iau2015");
    assert_eq!(
        c_call!(rm_blackhole_settings_set_named(
            b.ptr(),
            c.as_ptr(),
            c.len(),
            s.as_ptr(),
            s.len(),
            null_mut(),
        )),
        0
    );
    r.set_named(c, s).unwrap();
    assert_eq!(b.get(k).value, r.get(k).unwrap().value());
    assert_eq!(b.get(k).std_dev, r.get(k).unwrap().std_dev());
    let mut fp = 0u64;
    // SAFETY: valid pointers.
    assert_eq!(
        c_call!(rm_blackhole_settings_fingerprint(
            b.ptr(),
            &raw mut fp,
            null_mut()
        )),
        0
    );
    assert_eq!(fp, r.fingerprint());
}

#[test]
fn env_var_and_validate_match_rust() {
    let mut b = Block::new();
    let mut r = Settings::DEFAULT;
    let k = "constants.gravitational_constant";
    let (n, v) = ("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", "3e8");
    let mut used = -1i32;
    assert_eq!(
        c_call!(rm_blackhole_settings_apply_env_var(
            b.ptr(),
            n.as_ptr(),
            n.len(),
            v.as_ptr(),
            v.len(),
            &raw mut used,
            null_mut(),
        )),
        0
    );
    assert_eq!(used, 1);
    r.apply_env_var(n, v).unwrap();
    let (n, v) = ("HOME", "/x");
    assert_eq!(
        c_call!(rm_blackhole_settings_apply_env_var(
            b.ptr(),
            n.as_ptr(),
            n.len(),
            v.as_ptr(),
            v.len(),
            &raw mut used,
            null_mut(),
        )),
        0
    );
    assert_eq!(used, 0);
    assert_eq!(
        c_call!(rm_blackhole_settings_validate(b.ptr(), null_mut())),
        0
    );
    assert_eq!(b.get(k).value, r.get(k).unwrap().value());
    assert_eq!(b.get(k).std_dev, r.get(k).unwrap().std_dev());
    let mut fp = 0u64;
    // SAFETY: valid pointers.
    assert_eq!(
        c_call!(rm_blackhole_settings_fingerprint(
            b.ptr(),
            &raw mut fp,
            null_mut()
        )),
        0
    );
    assert_eq!(fp, r.fingerprint());
}

#[test]
fn invalid_settings_leave_the_block_unchanged() {
    let mut b = Block::new();
    let k = "constants.gravitational_constant";
    let before = b.get(k);
    // A negative standard deviation is refused before the settings are touched.
    let st = c_call!(rm_blackhole_settings_set(
        b.ptr(),
        k.as_ptr(),
        k.len(),
        1.0,
        -1.0,
        null_mut()
    ));
    assert_eq!(st, RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV);
    let st = c_call!(rm_blackhole_settings_set(
        b.ptr(),
        k.as_ptr(),
        k.len(),
        -1.0,
        0.0,
        null_mut()
    ));
    assert_eq!(st, RM_BLACKHOLE_CONFIG_OUT_OF_RANGE);
    let st = c_call!(rm_blackhole_settings_set_fraction(
        b.ptr(),
        k.as_ptr(),
        k.len(),
        1,
        0,
        null_mut()
    ));
    assert_eq!(st, RM_BLACKHOLE_CONFIG_BAD_NUMBER);
    let bad = "nope";
    let st = c_call!(rm_blackhole_settings_get(
        b.ptr(),
        bad.as_ptr(),
        bad.len(),
        &mut RmBlackholeMeasured {
            value: 0.0,
            std_dev: 0.0,
        },
        null_mut(),
    ));
    assert_eq!(st, RM_BLACKHOLE_CONFIG_UNKNOWN_KEY);
    assert_eq!(b.get(k), before);
}

#[test]
fn yaml_buffer_gives_the_needed_size_and_the_text() {
    let mut b = Block::new();
    let expect = Settings::DEFAULT.yaml().to_string();
    let mut needed = 0usize;
    // SAFETY: valid pointers; a null buffer with cap 0 asks for the size.
    let st = c_call!(rm_blackhole_settings_yaml(
        b.ptr(),
        null_mut(),
        0,
        &raw mut needed,
        null_mut()
    ));
    assert_eq!(st, RM_BLACKHOLE_BUFFER_TOO_SMALL);
    assert_eq!(needed, expect.len());
    let mut small = vec![7u8; needed];
    // SAFETY: valid pointers; the buffer has `cap` bytes.
    let st = c_call!(rm_blackhole_settings_yaml(
        b.ptr(),
        small.as_mut_ptr(),
        small.len(),
        &raw mut needed,
        null_mut(),
    ));
    assert_eq!(st, RM_BLACKHOLE_BUFFER_TOO_SMALL);
    assert!(small.iter().all(|&x| x == 7), "buffer changed by an error");
    let mut buf = vec![7u8; needed + 1];
    // SAFETY: as above.
    let st = c_call!(rm_blackhole_settings_yaml(
        b.ptr(),
        buf.as_mut_ptr(),
        buf.len(),
        &raw mut needed,
        null_mut(),
    ));
    assert_eq!(st, 0);
    assert_eq!(&buf[..needed], expect.as_bytes());
    assert_eq!(buf[needed], 0);
}

#[test]
fn info_gives_each_setting() {
    let mut n = 0usize;
    // SAFETY: valid pointers.
    assert_eq!(c_call!(rm_blackhole_settings_info_count(&raw mut n)), 0);
    assert_eq!(n, Settings::info().len());
    for (i, want) in Settings::info().iter().enumerate() {
        let mut info = core::mem::MaybeUninit::<RmBlackholeInfo>::uninit();
        // SAFETY: valid pointers; the struct is written on success.
        let info = {
            assert_eq!(
                c_call!(rm_blackhole_settings_info(i, info.as_mut_ptr(), null_mut())),
                0
            );
            // SAFETY: the successful export initialized every field of info.
            unsafe { info.assume_init() }
        };
        // SAFETY: static texts with the given lengths.
        let key = unsafe { core::slice::from_raw_parts(info.key, info.key_len) };
        assert_eq!(key, want.key.as_bytes());
        // SAFETY: as above.
        let text = unsafe { core::slice::from_raw_parts(info.text, info.text_len) };
        assert_eq!(text, want.text.as_bytes());
        assert_eq!(info.exact == 1, want.exact);
    }
    let mut d = empty_detail();
    let mut info = core::mem::MaybeUninit::<RmBlackholeInfo>::uninit();
    // SAFETY: valid pointers.
    let st = c_call!(rm_blackhole_settings_info(n, info.as_mut_ptr(), &raw mut d));
    assert_eq!(st, RM_BLACKHOLE_BAD_ARGUMENT);
}

#[test]
fn null_size_pointers_leave_outputs_unchanged() {
    let all = [c_call!(rm_blackhole_settings_size(null_mut()))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_align_pointers_leave_outputs_unchanged() {
    let all = [c_call!(rm_blackhole_settings_align(null_mut()))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_default_pointers_leave_outputs_unchanged() {
    let null_s: *mut RmBlackholeSettings = null_mut();
    let all = [c_call!(rm_blackhole_settings_default(null_s, null_mut()))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_get_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let mut m = RmBlackholeMeasured {
        value: 0.0,
        std_dev: 0.0,
    };
    let all = [
        c_call!(rm_blackhole_settings_get(
            null_s,
            k,
            t,
            &raw mut m,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_get(
            s,
            null(),
            t,
            &raw mut m,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_get(s, k, t, null_mut(), null_mut())),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(
        (m.value, m.std_dev),
        (0.0, 0.0),
        "outputs changed by an error"
    );
}

#[test]
fn null_set_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let all = [
        c_call!(rm_blackhole_settings_set(
            null_s,
            k,
            t,
            1.0,
            0.0,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_set(
            s,
            null(),
            t,
            1.0,
            0.0,
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_set_fraction_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let all = [
        c_call!(rm_blackhole_settings_set_fraction(
            null_s,
            k,
            t,
            1,
            2,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_set_fraction(
            s,
            null(),
            t,
            1,
            2,
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_set_named_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let all = [
        c_call!(rm_blackhole_settings_set_named(
            null_s,
            k,
            t,
            k,
            t,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_set_named(
            s,
            k,
            t,
            null(),
            t,
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_apply_yaml_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let mut n = 0usize;
    let all = [
        c_call!(rm_blackhole_settings_apply_yaml(
            null_s,
            k,
            t,
            &raw mut n,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_yaml(
            s,
            null(),
            t,
            &raw mut n,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_yaml(
            s,
            k,
            t,
            null_mut(),
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(n, 0, "output changed by an error");
}

#[test]
fn null_apply_env_text_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let mut n = 0usize;
    let all = [
        c_call!(rm_blackhole_settings_apply_env_text(
            null_s,
            k,
            t,
            &raw mut n,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_env_text(
            s,
            null(),
            t,
            &raw mut n,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_env_text(
            s,
            k,
            t,
            null_mut(),
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(n, 0, "output changed by an error");
}

#[test]
fn null_apply_env_var_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let null_s: *mut RmBlackholeSettings = null_mut();
    let (k, t) = (b"constants.speed_of_light".as_ptr(), 24usize);
    let mut u = 0i32;
    let all = [
        c_call!(rm_blackhole_settings_apply_env_var(
            null_s,
            k,
            t,
            k,
            t,
            &raw mut u,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_env_var(
            s,
            null(),
            t,
            k,
            t,
            &raw mut u,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_env_var(
            s,
            k,
            t,
            null(),
            t,
            &raw mut u,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_apply_env_var(
            s,
            k,
            t,
            k,
            t,
            null_mut(),
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(u, 0, "output changed by an error");
}

#[test]
fn null_yaml_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let mut n = 0usize;
    let all = [
        c_call!(rm_blackhole_settings_yaml(
            null(),
            null_mut(),
            0,
            &raw mut n,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_yaml(
            s,
            null_mut(),
            0,
            null_mut(),
            null_mut()
        )),
        c_call!(rm_blackhole_settings_yaml(
            s,
            null_mut(),
            5,
            &raw mut n,
            null_mut()
        )),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(n, 0, "output changed by an error");
}

#[test]
fn null_fingerprint_pointers_leave_outputs_unchanged() {
    let mut b = Block::new();
    let s = b.ptr();
    let mut f = 0u64;
    let all = [
        c_call!(rm_blackhole_settings_fingerprint(
            null(),
            &raw mut f,
            null_mut()
        )),
        c_call!(rm_blackhole_settings_fingerprint(s, null_mut(), null_mut())),
    ];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
    assert_eq!(f, 0, "output changed by an error");
}

#[test]
fn null_validate_pointers_leave_outputs_unchanged() {
    let all = [c_call!(rm_blackhole_settings_validate(null(), null_mut()))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_info_count_pointers_leave_outputs_unchanged() {
    let all = [c_call!(rm_blackhole_settings_info_count(null_mut()))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn null_info_pointers_leave_outputs_unchanged() {
    let all = [c_call!(rm_blackhole_settings_info(
        0,
        null_mut(),
        null_mut()
    ))];
    for (i, st) in all.iter().enumerate() {
        assert_eq!(*st, RM_BLACKHOLE_NULL_POINTER, "call {i}");
    }
}

#[test]
fn each_null_pointer_gives_its_status() {
    let k = b"constants.speed_of_light".as_ptr();
    let t = 24usize;
    let mut m = RmBlackholeMeasured {
        value: 0.0,
        std_dev: 0.0,
    };
    let mut d = empty_detail();
    let st = c_call!(rm_blackhole_settings_get(
        null(),
        k,
        t,
        &raw mut m,
        &raw mut d
    ));
    assert_eq!(st, RM_BLACKHOLE_NULL_POINTER);
    assert_eq!((d.kind, d.argument_len), (st, "settings".len()));
    assert_eq!((m.value, m.std_dev), (0.0, 0.0));
}

#[test]
fn a_block_with_a_wrong_alignment_and_bad_utf8_are_refused() {
    let mut b = Block::new();
    // SAFETY: the pointer is one byte inside the block; the call refuses it before any read.
    let st = {
        {
            c_call!(rm_blackhole_settings_validate(
                b.ptr().cast::<u8>().wrapping_add(1).cast(),
                null_mut()
            ))
        }
    };
    assert_eq!(st, RM_BLACKHOLE_BAD_ARGUMENT);
    let bad = [0xffu8, 0xfe];
    // SAFETY: valid pointers.
    let st = c_call!(rm_blackhole_settings_set_fraction(
        b.ptr(),
        bad.as_ptr(),
        2,
        1,
        2,
        null_mut()
    ));
    assert_eq!(st, RM_BLACKHOLE_BAD_ARGUMENT);
}

#[test]
fn error_kinds_map_to_one_code_each() {
    use ricemath_blackhole::{Error, Unavailable, UncertainError};
    let mut d = empty_detail();
    assert_eq!(
        status_of_error(Error::OutOfRange { argument: "spin" }, &raw mut d),
        RM_BLACKHOLE_ERROR_OUT_OF_RANGE
    );
    assert_eq!(d.argument_len, 4);
    assert_eq!(
        status_of_error(Error::NotFinite { argument: "a" }, null_mut()),
        RM_BLACKHOLE_ERROR_NOT_FINITE
    );
    assert_eq!(
        status_of_uncertain_error(UncertainError::BadStdDev { input: "m" }, null_mut()),
        RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV
    );
    assert_eq!(
        status_of_uncertain_error(UncertainError::BadCorrelation { reason: "r" }, null_mut()),
        RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION
    );
    assert_eq!(
        status_of_uncertain_error(
            UncertainError::Unavailable(Unavailable { reason: "r" }),
            null_mut()
        ),
        RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE
    );
    assert_eq!(
        status_of_uncertain_error(
            UncertainError::Plain(Error::NotFinite { argument: "a" }),
            null_mut()
        ),
        RM_BLACKHOLE_ERROR_NOT_FINITE
    );
    let w = ricemath_blackhole::Warning {
        kind: ricemath_blackhole::WarningKind::NearLimit,
        input: "spin",
    };
    let u = uncertain_to_c(ricemath_blackhole::Uncertain {
        value: 1.0,
        std_dev: 0.5,
        warning: Some(w),
    });
    assert_eq!(
        (u.warning_kind, u.warning_input_len),
        (RM_BLACKHOLE_WARNING_NEAR_LIMIT, 4)
    );
    let b = budget_to_c(ricemath_blackhole::Budget {
        value: 1.0,
        from_inputs: 2.0,
        from_settings: 3.0,
        scatter: 4.0,
        total: 5.0,
        warning: None,
    });
    assert_eq!((b.total, b.warning_kind), (5.0, RM_BLACKHOLE_WARNING_NONE));
}
