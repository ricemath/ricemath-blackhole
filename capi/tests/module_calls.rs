//! The C calls of the modules kerr, accretion, winds, subgrid, tde, binary, gw, remnant and orbit give
//! the bits of the Rust calls:
//! the reference files of these modules are replayed through the exports; each function has an invalid
//! input; a changed setting changes the result of a `_with` call as in Rust; the header lists each
//! public plain and `_with` function (the left-out forms are named with the reason).
#![expect(
    clippy::assert_is_empty,
    reason = "the assertion reports the number of missing exported forms"
)]
#![expect(
    clippy::borrow_as_ptr,
    reason = "C exports receive pointers to live local inputs and output values"
)]
#![expect(
    clippy::doc_markdown,
    reason = "the test descriptions name C and Rust types in plain prose"
)]
#![expect(
    clippy::indexing_slicing,
    reason = "fixture columns and caller-owned buffers have lengths checked by the test"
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
#![expect(
    clippy::unwrap_used,
    reason = "invalid fixture data or an unsuccessful reference call must fail the replay"
)]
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
            td
KIT NOTE, NOT FILE CONTENT: this output was shortened by the kit; the file on disk is whole; show a part with sed -n A,Bp FILE (kit removed 24631 bytes)
