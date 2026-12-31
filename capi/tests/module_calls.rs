//! The C calls of the modules kerr, accretion, winds, subgrid, tde, binary, gw, remnant and orbit give
//! the bits of the Rust calls:
//! the reference files of these modules are replayed through the exports; each function has an invalid
//! input; a changed setting changes the result of a `_with` call as in Rust; the header lists each
//! public plain and `_with` function (the left-out forms are named with the reason).
// The tests call the exports as a C caller does.
#![expect(
    unsafe_code,
    reason = "the tests must call unsafe C exports with caller-owned buffers"
)]

use core::ptr::null_mut;
use ricemath_blackhole::{
    Error, Measured, Settings, accretion, binary, gw, kerr, orbit, remnant, subgrid, tde, winds,
};
use ricemath_blackhole_capi::*;

type RustPlain = fn(&[f64]) -> Result<f64, Error>;
type RustWith = fn(&Settings, &[f64]) -> Result<f64, Error>;
type CPlain = fn(&[f64], *mut f64, *mut RmBlackholeDetail) -> i32;
type CWith = fn(*const RmBlackholeSettings, &[f64], *mut f64, *mut RmBlackholeDetail) -> i32;

struct Entry {
    name: &'static str,
    n: usize,
    rust_plain: RustPlain,
    c_plain: CPlain,
    with: Option<(RustWith, CWith)>,
}

macro_rules! plain {
    ($m:ident, $f:ident, $c:ident, ($($i:literal),+)) => {
        Entry {
            name: stringify!($f),
            n: [$($i),+].len(),
            rust_plain: |x| $m::$f($(x[$i]),+),
            // SAFETY: the pointers are valid locals of the test.
            c_plain: |x, out, d| unsafe { $c($(x[$i],)+ out, d) },
            with: None,
        }
    };
}

macro_rules! both {
    ($m:ident, $f:ident, $fw:ident, $c:ident, $cw:ident, ($($i:literal),+)) => {
        Entry {
            name: stringify!($f),
            n: [$($i),+].len(),
            rust_plain: |x| $m::$f($(x[$i]),+),
            // SAFETY: the pointers are valid locals of the test.
            c_plain: |x, out, d| unsafe { $c($(x[$i],)+ out, d) },
            with: Some((
                |s, x| $m::$fw(s, $(x[$i]),+),
                // SAFETY: the pointers are valid locals of the test.
                |s, x, out, d| unsafe { $cw(s, $(x[$i],)+ out, d) },
            )),
        }
    };
}

fn table() -> Vec<Entry> {
    vec![
        both!(
            kerr,
            gravitational_radius,
            gravitational_radius_with,
            rm_blackhole_kerr_gravitational_radius,
            rm_blackhole_kerr_gravitational_radius_with,
            (0)
        ),
        plain!(
            kerr,
            horizon_radius_rg,
            rm_blackhole_kerr_horizon_radius_rg,
            (0)
        ),
        plain!(kerr, isco_radius_rg, rm_blackhole_kerr_isco_radius_rg, (0)),
        plain!(
            kerr,
            photon_orbit_radius_rg,
            rm_blackhole_kerr_photon_orbit_radius_rg,
            (0)
        ),
        plain!(
            kerr,
            orbit_specific_energy,
            rm_blackhole_kerr_orbit_specific_energy,
            (0, 1)
        ),
        plain!(
            kerr,
            isco_efficiency,
            rm_blackhole_kerr_isco_efficiency,
            (0)
        ),
        both!(
            kerr,
            orbital_frequency_hz,
            orbital_frequency_hz_with,
            rm_blackhole_kerr_orbital_frequency_hz,
            rm_blackhole_kerr_orbital_frequency_hz_with,
            (0, 1, 2)
        ),
        both!(
            kerr,
            radial_epicyclic_frequency_hz,
            radial_epicyclic_frequency_hz_with,
            rm_blackhole_kerr_radial_epicyclic_frequency_hz,
            rm_blackhole_kerr_radial_epicyclic_frequency_hz_with,
            (0, 1, 2)
        ),
        both!(
            kerr,
            vertical_epicyclic_frequency_hz,
            vertical_epicyclic_frequency_hz_with,
            rm_blackhole_kerr_vertical_epicyclic_frequency_hz,
            rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with,
            (0, 1, 2)
        ),
        plain!(
            kerr,
            spin_from_isco_efficiency,
            rm_blackhole_kerr_spin_from_isco_efficiency,
            (0)
        ),
        both!(
            accretion,
            eddington_luminosity_erg_s,
            eddington_luminosity_erg_s_with,
            rm_blackhole_accretion_eddington_luminosity_erg_s,
            rm_blackhole_accretion_eddington_luminosity_erg_s_with,
            (0)
        ),
        both!(
            accretion,
            eddington_accretion_rate_msun_yr,
            eddington_accretion_rate_msun_yr_with,
            rm_blackhole_accretion_eddington_accretion_rate_msun_yr,
            rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with,
            (0)
        ),
        both!(
            accretion,
            thin_disc_flux,
            thin_disc_flux_with,
            rm_blackhole_accretion_thin_disc_flux,
            rm_blackhole_accretion_thin_disc_flux_with,
            (0, 1, 2, 3)
        ),
        both!(
            accretion,
            thin_disc_temperature,
            thin_disc_temperature_with,
            rm_blackhole_accretion_thin_disc_temperature,
            rm_blackhole_accretion_thin_disc_temperature_with,
            (0, 1, 2, 3)
        ),
        both!(
            accretion,
            disc_viscous_time_yr,
            disc_viscous_time_yr_with,
            rm_blackhole_accretion_disc_viscous_time_yr,
            rm_blackhole_accretion_disc_viscous_time_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            accretion,
            toomre_q_gas,
            toomre_q_gas_with,
            rm_blackhole_accretion_toomre_q_gas,
            rm_blackhole_accretion_toomre_q_gas_with,
            (0, 1, 2)
        ),
        both!(
            accretion,
            bondi_radius,
            bondi_radius_with,
            rm_blackhole_accretion_bondi_radius,
            rm_blackhole_accretion_bondi_radius_with,
            (0, 1)
        ),
        plain!(
            accretion,
            bondi_eigenvalue,
            rm_blackhole_accretion_bondi_eigenvalue,
            (0)
        ),
        both!(
            accretion,
            bondi_accretion_rate_msun_yr,
            bondi_accretion_rate_msun_yr_with,
            rm_blackhole_accretion_bondi_accretion_rate_msun_yr,
            rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            accretion,
            bondi_hoyle_lyttleton_rate_msun_yr,
            bondi_hoyle_lyttleton_rate_msun_yr_with,
            rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr,
            rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            winds,
            momentum_driven_critical_mass_msun,
            momentum_driven_critical_mass_msun_with,
            rm_blackhole_winds_momentum_driven_critical_mass_msun,
            rm_blackhole_winds_momentum_driven_critical_mass_msun_with,
            (0, 1)
        ),
        both!(
            winds,
            energy_driven_shell_speed_km_s,
            energy_driven_shell_speed_km_s_with,
            rm_blackhole_winds_energy_driven_shell_speed_km_s,
            rm_blackhole_winds_energy_driven_shell_speed_km_s_with,
            (0, 1, 2)
        ),
        both!(
            winds,
            energy_driven_outflow_speed_km_s,
            energy_driven_outflow_speed_km_s_with,
            rm_blackhole_winds_energy_driven_outflow_speed_km_s,
            rm_blackhole_winds_energy_driven_outflow_speed_km_s_with,
            (0, 1, 2, 3)
        ),
        both!(
            subgrid,
            capped_bondi_rate_msun_yr,
            capped_bondi_rate_msun_yr_with,
            rm_blackhole_subgrid_capped_bondi_rate_msun_yr,
            rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with,
            (0, 1, 2, 3, 4)
        ),
        plain!(
            subgrid,
            rotation_limited_accretion_factor,
            rm_blackhole_subgrid_rotation_limited_accretion_factor,
            (0, 1, 2)
        ),
        both!(
            subgrid,
            density_boost_factor,
            density_boost_factor_with,
            rm_blackhole_subgrid_density_boost_factor,
            rm_blackhole_subgrid_density_boost_factor_with,
            (0)
        ),
        both!(
            subgrid,
            thermal_feedback_power_erg_s,
            thermal_feedback_power_erg_s_with,
            rm_blackhole_subgrid_thermal_feedback_power_erg_s,
            rm_blackhole_subgrid_thermal_feedback_power_erg_s_with,
            (0)
        ),
        both!(
            subgrid,
            black_hole_growth_rate_msun_yr,
            black_hole_growth_rate_msun_yr_with,
            rm_blackhole_subgrid_black_hole_growth_rate_msun_yr,
            rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with,
            (0)
        ),
        both!(
            tde,
            tidal_radius,
            tidal_radius_with,
            rm_blackhole_tde_tidal_radius,
            rm_blackhole_tde_tidal_radius_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            tidal_radius_rg,
            tidal_radius_rg_with,
            rm_blackhole_tde_tidal_radius_rg,
            rm_blackhole_tde_tidal_radius_rg_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            penetration_factor,
            penetration_factor_with,
            rm_blackhole_tde_penetration_factor,
            rm_blackhole_tde_penetration_factor_with,
            (0, 1, 2, 3)
        ),
        both!(
            tde,
            hills_mass_msun,
            hills_mass_msun_with,
            rm_blackhole_tde_hills_mass_msun,
            rm_blackhole_tde_hills_mass_msun_with,
            (0, 1)
        ),
        both!(
            tde,
            debris_energy_spread,
            debris_energy_spread_with,
            rm_blackhole_tde_debris_energy_spread,
            rm_blackhole_tde_debris_energy_spread_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            fallback_time_yr,
            fallback_time_yr_with,
            rm_blackhole_tde_fallback_time_yr,
            rm_blackhole_tde_fallback_time_yr_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            peak_fallback_rate_msun_yr,
            peak_fallback_rate_msun_yr_with,
            rm_blackhole_tde_peak_fallback_rate_msun_yr,
            rm_blackhole_tde_peak_fallback_rate_msun_yr_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            fallback_rate_msun_yr,
            fallback_rate_msun_yr_with,
            rm_blackhole_tde_fallback_rate_msun_yr,
            rm_blackhole_tde_fallback_rate_msun_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            tde,
            peak_fallback_eddington_ratio,
            peak_fallback_eddington_ratio_with,
            rm_blackhole_tde_peak_fallback_eddington_ratio,
            rm_blackhole_tde_peak_fallback_eddington_ratio_with,
            (0, 1, 2)
        ),
        both!(
            tde,
            super_eddington_end_time_yr,
            super_eddington_end_time_yr_with,
            rm_blackhole_tde_super_eddington_end_time_yr,
            rm_blackhole_tde_super_eddington_end_time_yr_with,
            (0, 1, 2)
        ),
        plain!(
            binary,
            chirp_mass_msun,
            rm_blackhole_binary_chirp_mass_msun,
            (0, 1)
        ),
        plain!(
            binary,
            eccentricity_enhancement,
            rm_blackhole_binary_eccentricity_enhancement,
            (0)
        ),
        both!(
            binary,
            merger_time_yr,
            merger_time_yr_with,
            rm_blackhole_binary_merger_time_yr,
            rm_blackhole_binary_merger_time_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            binary,
            stellar_hardening_time_yr,
            stellar_hardening_time_yr_with,
            rm_blackhole_binary_stellar_hardening_time_yr,
            rm_blackhole_binary_stellar_hardening_time_yr_with,
            (0, 1, 2, 3)
        ),
        both!(
            gw,
            gw_frequency_hz,
            gw_frequency_hz_with,
            rm_blackhole_gw_gw_frequency_hz,
            rm_blackhole_gw_gw_frequency_hz_with,
            (0, 1)
        ),
        both!(
            gw,
            strain_amplitude_face_on,
            strain_amplitude_face_on_with,
            rm_blackhole_gw_strain_amplitude_face_on,
            rm_blackhole_gw_strain_amplitude_face_on_with,
            (0, 1, 2)
        ),
        plain!(
            gw,
            background_characteristic_strain,
            rm_blackhole_gw_background_characteristic_strain,
            (0, 1, 2, 3)
        ),
        plain!(gw, hellings_downs, rm_blackhole_gw_hellings_downs, (0)),
        both!(
            remnant,
            final_spin_aligned,
            final_spin_aligned_with,
            rm_blackhole_remnant_final_spin_aligned,
            rm_blackhole_remnant_final_spin_aligned_with,
            (0, 1, 2)
        ),
        both!(
            remnant,
            final_spin,
            final_spin_with,
            rm_blackhole_remnant_final_spin,
            rm_blackhole_remnant_final_spin_with,
            (0, 1, 2, 3, 4, 5)
        ),
        both!(
            remnant,
            final_mass_fraction,
            final_mass_fraction_with,
            rm_blackhole_remnant_final_mass_fraction,
            rm_blackhole_remnant_final_mass_fraction_with,
            (0, 1, 2)
        ),
        both!(
            remnant,
            recoil_speed_km_s,
            recoil_speed_km_s_with,
            rm_blackhole_remnant_recoil_speed_km_s,
            rm_blackhole_remnant_recoil_speed_km_s_with,
            (0, 1, 2, 3, 4, 5, 6)
        ),
        both!(
            orbit,
            orbital_period_yr,
            orbital_period_yr_with,
            rm_blackhole_orbit_orbital_period_yr,
            rm_blackhole_orbit_orbital_period_yr_with,
            (0, 1)
        ),
        plain!(
            orbit,
            eccentric_anomaly_rad,
            rm_blackhole_orbit_eccentric_anomaly_rad,
            (0, 1)
        ),
        plain!(
            orbit,
            true_anomaly_rad,
            rm_blackhole_orbit_true_anomaly_rad,
            (0, 1)
        ),
        plain!(
            orbit,
            sky_offset_north_arcsec,
            rm_blackhole_orbit_sky_offset_north_arcsec,
            (0, 1, 2, 3, 4, 5)
        ),
        plain!(
            orbit,
            sky_offset_east_arcsec,
            rm_blackhole_orbit_sky_offset_east_arcsec,
            (0, 1, 2, 3, 4, 5)
        ),
        both!(
            orbit,
            radial_velocity_km_s,
            radial_velocity_km_s_with,
            rm_blackhole_orbit_radial_velocity_km_s,
            rm_blackhole_orbit_radial_velocity_km_s_with,
            (0, 1, 2, 3, 4, 5)
        ),
        both!(
            orbit,
            schwarzschild_precession_rad,
            schwarzschild_precession_rad_with,
            rm_blackhole_orbit_schwarzschild_precession_rad,
            rm_blackhole_orbit_schwarzschild_precession_rad_with,
            (0, 1, 2)
        ),
        both!(
            orbit,
            relativistic_redshift,
            relativistic_redshift_with,
            rm_blackhole_orbit_relativistic_redshift,
            rm_blackhole_orbit_relativistic_redshift_with,
            (0, 1, 2, 3)
        ),
        both!(
            orbit,
            roemer_delay_s,
            roemer_delay_s_with,
            rm_blackhole_orbit_roemer_delay_s,
            rm_blackhole_orbit_roemer_delay_s_with,
            (0, 1, 2, 3, 4)
        ),
        both!(
            orbit,
            shapiro_delay_s,
            shapiro_delay_s_with,
            rm_blackhole_orbit_shapiro_delay_s,
            rm_blackhole_orbit_shapiro_delay_s_with,
            (0, 1, 2, 3, 4)
        ),
    ]
}

const SENTINEL: f64 = -12345.678;

/// A block of the caller (16 byte alignment, big enough).
struct Block(Vec<u128>);

impl Block {
    fn new() -> Self {
        let mut size = 0usize;
        // SAFETY: the pointer is a valid local.
        assert_eq!(unsafe { rm_blackhole_settings_size(&mut size) }, 0);
        let mut b = Block(vec![0; size.div_ceil(16)]);
        // SAFETY: the block has the size and a sufficient alignment.
        assert_eq!(
            unsafe { rm_blackhole_settings_default(b.ptr(), null_mut()) },
            0
        );
        b
    }
    fn ptr(&mut self) -> *mut RmBlackholeSettings {
        self.0.as_mut_ptr().cast()
    }
}

/// The expected status of a Rust result, and the bits when it is a value.
fn expect(r: Result<f64, Error>) -> (i32, Option<u64>) {
    match r {
        Ok(v) => (0, Some(v.to_bits())),
        Err(e) => (status_of_error(e, null_mut()), None),
    }
}

/// The status and the output of a C call (the output is the sentinel after an error).
fn run_c(call: impl FnOnce(*mut f64) -> i32) -> (i32, u64) {
    let mut out = SENTINEL;
    let st = call(&mut out);
    (st, out.to_bits())
}

fn check_same(label: &str, rust: Result<f64, Error>, c: (i32, u64)) {
    let (st, bits) = expect(rust);
    assert_eq!(c.0, st, "{label}: status");
    match bits {
        Some(b) => assert_eq!(c.1, b, "{label}: bits"),
        None => assert_eq!(
            c.1,
            SENTINEL.to_bits(),
            "{label}: out changed after an error"
        ),
    }
}

/// The rows of a reference file: function name and the inputs.
fn rows(data: &str) -> Vec<(String, Vec<f64>)> {
    rows_n(data, 5)
}

/// The same; `default_n` is the number of input columns of a file with no header line.
fn rows_n(data: &str, default_n: usize) -> Vec<(String, Vec<f64>)> {
    let mut lines = data.lines();
    // Some files have no header line: a fixed number of input columns. The others have a header.
    let first = data.lines().next().unwrap();
    let n_in = if first.starts_with("function\t") {
        lines.next();
        first.split('\t').filter(|h| h.starts_with("in")).count()
    } else {
        default_n
    };
    lines
        .map(|l| {
            let c: Vec<&str> = l.split('\t').collect();
            let x = c[1..=n_in]
                .iter()
                .filter(|t| !t.is_empty())
                .map(|t| t.parse::<f64>().unwrap())
                .collect();
            (c[0].to_string(), x)
        })
        .collect()
}

fn all_rows() -> Vec<(String, Vec<f64>)> {
    let mut v = rows(include_str!("../../tests/data/kerr.tsv"));
    v.extend(rows(include_str!("../../tests/data/accretion.tsv")));
    v.extend(rows(include_str!("../../tests/data/winds.tsv")));
    v.extend(rows_n(include_str!("../../tests/data/tde.tsv"), 4));
    v.extend(rows_n(include_str!("../../tests/data/binary.tsv"), 4));
    v.extend(rows_n(include_str!("../../tests/data/remnant.tsv"), 7));
    v.extend(rows_n(include_str!("../../tests/data/orbit.tsv"), 6));
    // The `check_` rows compare a function with an exact value of another form; the `qnm_` rows name a
    // calibration set and are replayed by their own test.
    v.retain(|(n, _)| !n.starts_with("check_") && !n.starts_with("qnm_"));
    v
}

/// The rows of the quasinormal modes: function, calibration set key and inputs.
fn qnm_rows() -> Vec<(String, String, Vec<f64>)> {
    rows_n(include_str!("../../tests/data/remnant.tsv"), 7)
        .into_iter()
        .filter_map(|(n, x)| {
            let (f, k) = n.split_once(':')?;
            f.starts_with("qnm_")
                .then(|| (f.to_string(), k.to_string(), x))
        })
        .collect()
}

#[test]
fn the_quasinormal_mode_calls_replay_with_the_bits_of_the_rust_calls() {
    let mut block = Block::new();
    let mut count = 0;
    for (f, key, x) in qnm_rows() {
        let mode = ricemath_blackhole::QuasinormalMode::by_key(&key).expect("a shipped key");
        let k = key.as_bytes();
        let p = block.ptr();
        // SAFETY (all calls below): the key is valid text and the pointers are valid locals.
        if f == "qnm_frequency_hz" {
            let rust = remnant::qnm_frequency_hz(&mode, x[0], x[1]);
            check_same(
                &key,
                rust,
                run_c(|o| unsafe {
                    rm_blackhole_remnant_qnm_frequency_hz(
                        k.as_ptr(),
                        k.len(),
                        x[0],
                        x[1],
                        o,
                        null_mut(),
                    )
                }),
            );
            check_same(
                &key,
                remnant::qnm_frequency_hz_with(&Settings::DEFAULT, &mode, x[0], x[1]),
                run_c(|o| unsafe {
                    rm_blackhole_remnant_qnm_frequency_hz_with(
                        p,
                        k.as_ptr(),
                        k.len(),
                        x[0],
                        x[1],
                        o,
                        null_mut(),
                    )
                }),
            );
        } else {
            check_same(
                &key,
                remnant::qnm_quality_factor(&mode, x[0]),
                run_c(|o| unsafe {
                    rm_blackhole_remnant_qnm_quality_factor(
                        k.as_ptr(),
                        k.len(),
                        x[0],
                        o,
                        null_mut(),
                    )
                }),
            );
        }
        count += 1;
    }
    assert!(count >= 30, "only {count} rows");
}

#[test]
fn the_quasinormal_mode_calls_have_invalid_inputs_and_a_wrong_key_gives_the_unknown_set_status() {
    let mut block = Block::new();
    let p = block.ptr();
    let good = b"berti06_l2_m2_n0";
    let bad = b"no_such_mode";
    // SAFETY (all calls below): the keys are valid text and the pointers are valid locals.
    {
        // A wrong key: the status of an unknown set, and `out` stays.
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_frequency_hz(
                    bad.as_ptr(),
                    bad.len(),
                    10.0,
                    0.5,
                    o,
                    null_mut(),
                )
            }
        });
        assert_eq!(c, (RM_BLACKHOLE_CONFIG_UNKNOWN_SET, SENTINEL.to_bits()));
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_frequency_hz_with(
                    p,
                    bad.as_ptr(),
                    bad.len(),
                    10.0,
                    0.5,
                    o,
                    null_mut(),
                )
            }
        });
        assert_eq!(c, (RM_BLACKHOLE_CONFIG_UNKNOWN_SET, SENTINEL.to_bits()));
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_quality_factor(bad.as_ptr(), bad.len(), 0.5, o, null_mut())
            }
        });
        assert_eq!(c, (RM_BLACKHOLE_CONFIG_UNKNOWN_SET, SENTINEL.to_bits()));
        // A NaN input, a null key and a null output.
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_frequency_hz(
                    good.as_ptr(),
                    good.len(),
                    f64::NAN,
                    0.5,
                    o,
                    null_mut(),
                )
            }
        });
        assert_ne!(c.0, 0);
        assert_eq!(c.1, SENTINEL.to_bits());
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_quality_factor(
                    good.as_ptr(),
                    good.len(),
                    f64::NAN,
                    o,
                    null_mut(),
                )
            }
        });
        assert_ne!(c.0, 0);
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_quality_factor(core::ptr::null(), 0, 0.5, o, null_mut())
            }
        });
        assert_eq!(c.0, RM_BLACKHOLE_NULL_POINTER);
        let st = 
// SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
unsafe { rm_blackhole_remnant_qnm_frequency_hz(
            good.as_ptr(),
            good.len(),
            10.0,
            0.5,
            null_mut(),
            null_mut(),
        ) };
        assert_eq!(st, RM_BLACKHOLE_NULL_POINTER);
        let c = run_c(|o| {
            // SAFETY: the enclosing test supplies live buffers or checks null-pointer rejection.
            unsafe {
                rm_blackhole_remnant_qnm_frequency_hz_with(
                    core::ptr::null(),
                    good.as_ptr(),
                    good.len(),
                    10.0,
                    0.5,
                    o,
                    null_mut(),
                )
            }
        });
        assert_eq!(c.0, RM_BLACKHOLE_NULL_POINTER);
    }
}

#[test]
fn a_changed_constant_changes_the_quasinormal_frequency_as_in_rust() {
    let mut block = Block::new();
    let key = "constants.speed_of_light";
    let m = Settings::DEFAULT.get(key).unwrap();
    let new = Measured::new(m.value() * 1.01, m.std_dev()).unwrap();
    let mut s = Settings::DEFAULT;
    s.set(key, new).unwrap();
    // SAFETY: valid block and key.
    assert_eq!(
        unsafe {
            rm_blackhole_settings_set(
                block.ptr(),
                key.as_ptr(),
                key.len(),
                new.value(),
                new.std_dev(),
                null_mut(),
            )
        },
        0
    );
    let k = b"berti06_l2_m2_n0";
    let p = block.ptr();
    let mode = ricemath_blackhole::QuasinormalMode::BERTI06_L2_M2_N0;
    let c = run_c(|o| {
        // SAFETY: valid key and pointers.
        unsafe {
            rm_blackhole_remnant_qnm_frequency_hz_with(
                p,
                k.as_ptr(),
                k.len(),
                10.0,
                0.5,
                o,
                null_mut(),
            )
        }
    });
    let changed = remnant::qnm_frequency_hz_with(&s, &mode, 10.0, 0.5);
    check_same("changed c", changed, c);
    assert_ne!(
        changed.unwrap().to_bits(),
        remnant::qnm_frequency_hz(&mode, 10.0, 0.5)
            .unwrap()
            .to_bits()
    );
}

#[test]
fn the_reference_files_replay_with_the_bits_of_the_rust_calls() {
    let t = table();
    let mut block = Block::new();
    let mut count = 0;
    for (name, x) in all_rows() {
        let Some(e) = t.iter().find(|e| e.name == name) else {
            // Functions of the other forms (`_u`, `_propagate`) and other modules have no row here.
            panic!("the reference file has the function {name}, which has no export");
        };
        assert!(x.len() >= e.n, "{name}: {} inputs", x.len());
        let label = format!("{name}{x:?}");
        check_same(
            &label,
            (e.rust_plain)(&x),
            run_c(|o| (e.c_plain)(&x, o, null_mut())),
        );
        if let Some((rw, cw)) = &e.with {
            let p = block.ptr();
            check_same(
                &label,
                rw(&Settings::DEFAULT, &x),
                run_c(|o| cw(p, &x, o, null_mut())),
            );
            // The default block gives the plain result.
            check_same(
                &label,
                (e.rust_plain)(&x),
                run_c(|o| cw(p, &x, o, null_mut())),
            );
        }
        count += 1;
    }
    assert!(count > 100, "only {count} rows");
}

#[test]
fn each_function_has_one_invalid_input_and_keeps_its_output() {
    let t = table();
    let mut block = Block::new();
    for e in &t {
        let mut x = vec![1.0; e.n];
        x[0] = f64::NAN;
        let rust = (e.rust_plain)(&x);
        assert!(rust.is_err(), "{}: NaN must be an error", e.name);
        let mut d = RmBlackholeDetail {
            kind: 0,
            argument: core::ptr::null(),
            argument_len: 0,
            reason: core::ptr::null(),
            reason_len: 0,
            line: 0,
            start: 0,
            end: 0,
        };
        let c = run_c(|o| (e.c_plain)(&x, o, &mut d));
        check_same(e.name, rust, c);
        assert_ne!(c.0, 0);
        assert_eq!(d.kind, c.0, "{}: detail", e.name);
        if let Some((rw, cw)) = &e.with {
            let p = block.ptr();
            check_same(
                e.name,
                rw(&Settings::DEFAULT, &x),
                run_c(|o| cw(p, &x, o, null_mut())),
            );
            // A null settings block, a null output and a null settings output pointer.
            let c = run_c(|o| cw(core::ptr::null(), &x, o, null_mut()));
            assert_eq!(c.0, RM_BLACKHOLE_NULL_POINTER, "{}", e.name);
            assert_eq!(c.1, SENTINEL.to_bits());
            let st = cw(p, &x, null_mut(), null_mut());
            assert_ne!(st, 0, "{}", e.name);
        }
        let st = (e.c_plain)(&x, null_mut(), null_mut());
        assert_eq!(st, RM_BLACKHOLE_NULL_POINTER, "{}", e.name);
    }
}

#[test]
fn a_changed_setting_changes_a_with_call_as_in_rust() {
    let t = table();
    // For each function: the first reference row that is valid.
    let data = all_rows();
    // The keys of the plain fields, and the fields of the calibration sets and of the constants.
    let mut keys: Vec<String> = Settings::info().iter().map(|i| i.key.to_string()).collect();
    for k in [
        "gravitational_constant",
        "speed_of_light",
        "planck_constant",
        "boltzmann_constant",
        "elementary_charge",
        "stefan_boltzmann_constant",
        "proton_mass",
        "electron_mass",
        "atomic_mass_constant",
        "thomson_cross_section",
        "solar_mass_parameter",
        "solar_luminosity",
        "solar_radius",
        "bolometric_zero_point_luminosity",
        "astronomical_unit",
        "parsec",
        "julian_year",
    ] {
        keys.push(format!("constants.{k}"));
    }
    for k in [
        "density_boost.threshold_density_cm3",
        "density_boost.slope",
        "thermal_feedback.radiative_efficiency",
        "thermal_feedback.coupling_efficiency",
        "remnant_spin.s4",
        "remnant_spin.s5",
        "remnant_spin.t0",
        "remnant_spin.t2",
        "remnant_spin.t3",
        "radiated_energy.p0",
        "radiated_energy.p1",
        "recoil.a_km_s",
        "recoil.b",
        "recoil.h_km_s",
        "recoil.v11_km_s",
        "recoil.va_km_s",
        "recoil.vb_km_s",
        "recoil.vc_km_s",
        "recoil.c2_km_s",
        "recoil.c3_km_s",
        "recoil.zeta_deg",
        "eccentric_merger_time.coefficient_1",
        "eccentric_merger_time.exponent_1",
        "eccentric_merger_time.coefficient_2",
        "eccentric_merger_time.exponent_2",
        "eccentric_merger_time.coefficient_3",
        "eccentric_merger_time.exponent_3",
    ] {
        keys.push(k.to_string());
    }
    let mut tested = 0;
    for e in &t {
        let Some((rw, cw)) = &e.with else { continue };
        let x = data
            .iter()
            .filter(|(n, _)| n == e.name)
            .map(|(_, x)| x)
            .find(|x| (e.rust_plain)(x).is_ok_and(|v| v.is_finite() && v != 0.0))
            .unwrap_or_else(|| panic!("{}: no valid row", e.name));
        let base = rw(&Settings::DEFAULT, x).unwrap();
        let mut changed = 0;
        for key in keys.iter().map(String::as_str) {
            let Some(m) = Settings::DEFAULT.get(key) else {
                continue;
            };
            if m.value() == 0.0 || !m.value().is_finite() {
                continue;
            }
            // The first factor that the range of the setting accepts.
            let mut s = Settings::DEFAULT;
            let mut new = m;
            let mut rust_set = s.set(key, m);
            for f in [1.01, 1.0001, 0.9999] {
                new = Measured::new(m.value() * f, m.std_dev()).unwrap();
                rust_set = s.set(key, new);
                if rust_set.is_ok() {
                    break;
                }
            }
            let mut block = Block::new();
            // SAFETY: valid block and key.
            let c_set = unsafe {
                rm_blackhole_settings_set(
                    block.ptr(),
                    key.as_ptr(),
                    key.len(),
                    new.value(),
                    new.std_dev(),
                    null_mut(),
                )
            };
            assert_eq!(rust_set.is_ok(), c_set == 0, "{key}");
            if rust_set.is_err() {
                continue;
            }
            let p = block.ptr();
            let r = rw(&s, x);
            check_same(
                &format!("{} {key}", e.name),
                r,
                run_c(|o| cw(p, x, o, null_mut())),
            );
            if r.is_ok_and(|v| v.to_bits() != base.to_bits()) {
                changed += 1;
            }
        }
        assert!(changed > 0, "{}: no setting changes the result", e.name);
        tested += 1;
    }
    assert_eq!(tested, t.iter().filter(|e| e.with.is_some()).count());
}

/// Forms that this header leaves out, with the reason. Each other public function of the four modules
/// has an export.
/// The forms `_u` and `_propagate` have their own exports; capi/tests/uncertain_calls.rs checks them.
const LEFT_OUT_SUFFIXES: [(&str, &str); 2] = [
    (
        "_u",
        "the calls with uncertainty are checked in uncertain_calls.rs",
    ),
    (
        "_propagate",
        "the calls with uncertainty are checked in uncertain_calls.rs",
    ),
];

#[test]
fn the_header_has_each_public_plain_and_with_function() {
    let header = include_str!("../include/ricemath_blackhole.h");
    let sources = [
        ("kerr", include_str!("../../src/kerr.rs")),
        ("accretion", include_str!("../../src/accretion.rs")),
        ("winds", include_str!("../../src/winds.rs")),
        ("subgrid", include_str!("../../src/subgrid.rs")),
        ("tde", include_str!("../../src/tde.rs")),
        ("binary", include_str!("../../src/binary.rs")),
        ("gw", include_str!("../../src/gw.rs")),
        ("remnant", include_str!("../../src/remnant.rs")),
        ("orbit", include_str!("../../src/orbit.rs")),
    ];
    let mut found = 0;
    for (module, src) in sources {
        // Plain functions are `pub fn`; the macro forms are named in the `forms!` calls.
        let mut names: Vec<String> = src
            .lines()
            .filter_map(|l| l.strip_prefix("pub fn "))
            .map(|l| l.split(['(', '<']).next().unwrap().to_string())
            .collect();
        for l in src.lines() {
            let l = l.trim();
            if l.starts_with("plain ") && !l.contains('$') {
                // `plain a, with b, u c, propagate d, ...`
                for part in l.split(',') {
                    let part = part.trim();
                    for key in ["plain ", "with "] {
                        if let Some(n) = part.strip_prefix(key) {
                            names.push(n.to_string());
                        }
                    }
                }
            }
        }
        names.sort();
        names.dedup();
        for n in names {
            if let Some((suffix, _reason)) = LEFT_OUT_SUFFIXES.iter().find(|(s, _)| n.ends_with(s))
            {
                assert!(!suffix.is_empty());
                continue;
            }
            let export = format!("int32_t rm_blackhole_{module}_{n}(");
            assert!(header.contains(&export), "no export for {module}::{n}");
            found += 1;
        }
    }
    // 48 for kerr, accretion, winds and subgrid; 59 more for tde, binary, gw, remnant and orbit.
    assert!(found >= 107, "{found} exports found");
}

#[test]
fn the_unknown_set_key_gives_its_status() {
    // The calibration sets are chosen by key in the settings block; a wrong key has its own status.
    let mut block = Block::new();
    let (k, v) = ("constants", "no_such_set");
    // SAFETY: valid block and texts.
    let st = unsafe {
        rm_blackhole_settings_set_named(
            block.ptr(),
            k.as_ptr(),
            k.len(),
            v.as_ptr(),
            v.len(),
            null_mut(),
        )
    };
    assert_eq!(st, RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
}
