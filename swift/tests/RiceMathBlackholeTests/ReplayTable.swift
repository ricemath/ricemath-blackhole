// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import RiceMathBlackhole

struct ReplayCall: Sendable {
    let inputs: Int
    let double: @Sendable (String, [Double]) throws -> Double
    let float: @Sendable (String, [Double]) throws -> Double
}

enum ReplayTable {
    static let calls: [String: ReplayCall] = [
        "gravitational_radius": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_gravitational_radius(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_gravitational_radius(Float(a[0]))) }),
        "horizon_radius_rg": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_horizon_radius_rg(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_horizon_radius_rg(Float(a[0]))) }),
        "isco_efficiency": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_isco_efficiency(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_isco_efficiency(Float(a[0]))) }),
        "isco_radius_rg": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_isco_radius_rg(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_isco_radius_rg(Float(a[0]))) }),
        "orbit_specific_energy": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.kerr_orbit_specific_energy(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.kerr_orbit_specific_energy(Float(a[0]), Float(a[1]))) }),
        "orbital_frequency_hz": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.kerr_orbital_frequency_hz(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.kerr_orbital_frequency_hz(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "photon_orbit_radius_rg": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_photon_orbit_radius_rg(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_photon_orbit_radius_rg(Float(a[0]))) }),
        "radial_epicyclic_frequency_hz": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.kerr_radial_epicyclic_frequency_hz(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.kerr_radial_epicyclic_frequency_hz(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "spin_from_isco_efficiency": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.kerr_spin_from_isco_efficiency(a[0]) },
            float: { mode, a in Double(try Blackhole.kerr_spin_from_isco_efficiency(Float(a[0]))) }),
        "vertical_epicyclic_frequency_hz": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.kerr_vertical_epicyclic_frequency_hz(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.kerr_vertical_epicyclic_frequency_hz(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "bondi_accretion_rate_msun_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.accretion_bondi_accretion_rate_msun_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.accretion_bondi_accretion_rate_msun_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "bondi_eigenvalue": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.accretion_bondi_eigenvalue(a[0]) },
            float: { mode, a in Double(try Blackhole.accretion_bondi_eigenvalue(Float(a[0]))) }),
        "bondi_hoyle_lyttleton_rate_msun_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "bondi_radius": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.accretion_bondi_radius(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.accretion_bondi_radius(Float(a[0]), Float(a[1]))) }),
        "disc_viscous_time_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.accretion_disc_viscous_time_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.accretion_disc_viscous_time_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "eddington_accretion_rate_msun_yr": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.accretion_eddington_accretion_rate_msun_yr(a[0]) },
            float: { mode, a in Double(try Blackhole.accretion_eddington_accretion_rate_msun_yr(Float(a[0]))) }),
        "eddington_luminosity_erg_s": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.accretion_eddington_luminosity_erg_s(a[0]) },
            float: { mode, a in Double(try Blackhole.accretion_eddington_luminosity_erg_s(Float(a[0]))) }),
        "thin_disc_flux": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.accretion_thin_disc_flux(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.accretion_thin_disc_flux(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "thin_disc_temperature": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.accretion_thin_disc_temperature(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.accretion_thin_disc_temperature(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "toomre_q_gas": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.accretion_toomre_q_gas(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.accretion_toomre_q_gas(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "energy_driven_outflow_speed_km_s": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.winds_energy_driven_outflow_speed_km_s(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.winds_energy_driven_outflow_speed_km_s(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "energy_driven_shell_speed_km_s": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.winds_energy_driven_shell_speed_km_s(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.winds_energy_driven_shell_speed_km_s(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "momentum_driven_critical_mass_msun": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.winds_momentum_driven_critical_mass_msun(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.winds_momentum_driven_critical_mass_msun(Float(a[0]), Float(a[1]))) }),
        "black_hole_growth_rate_msun_yr": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.subgrid_black_hole_growth_rate_msun_yr(a[0]) },
            float: { mode, a in Double(try Blackhole.subgrid_black_hole_growth_rate_msun_yr(Float(a[0]))) }),
        "capped_bondi_rate_msun_yr": ReplayCall(
            inputs: 5,
            double: { mode, a in try Blackhole.subgrid_capped_bondi_rate_msun_yr(a[0], a[1], a[2], a[3], a[4]) },
            float: { mode, a in Double(try Blackhole.subgrid_capped_bondi_rate_msun_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]))) }),
        "density_boost_factor": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.subgrid_density_boost_factor(a[0]) },
            float: { mode, a in Double(try Blackhole.subgrid_density_boost_factor(Float(a[0]))) }),
        "rotation_limited_accretion_factor": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.subgrid_rotation_limited_accretion_factor(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.subgrid_rotation_limited_accretion_factor(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "thermal_feedback_power_erg_s": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.subgrid_thermal_feedback_power_erg_s(a[0]) },
            float: { mode, a in Double(try Blackhole.subgrid_thermal_feedback_power_erg_s(Float(a[0]))) }),
        "debris_energy_spread": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_debris_energy_spread(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_debris_energy_spread(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "fallback_rate_msun_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.tde_fallback_rate_msun_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.tde_fallback_rate_msun_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "fallback_time_yr": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_fallback_time_yr(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_fallback_time_yr(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "hills_mass_msun": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.tde_hills_mass_msun(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.tde_hills_mass_msun(Float(a[0]), Float(a[1]))) }),
        "peak_fallback_eddington_ratio": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_peak_fallback_eddington_ratio(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_peak_fallback_eddington_ratio(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "peak_fallback_rate_msun_yr": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_peak_fallback_rate_msun_yr(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_peak_fallback_rate_msun_yr(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "penetration_factor": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.tde_penetration_factor(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.tde_penetration_factor(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "super_eddington_end_time_yr": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_super_eddington_end_time_yr(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_super_eddington_end_time_yr(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "tidal_radius": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_tidal_radius(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_tidal_radius(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "tidal_radius_rg": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.tde_tidal_radius_rg(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.tde_tidal_radius_rg(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "chirp_mass_msun": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.binary_chirp_mass_msun(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.binary_chirp_mass_msun(Float(a[0]), Float(a[1]))) }),
        "eccentricity_enhancement": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.binary_eccentricity_enhancement(a[0]) },
            float: { mode, a in Double(try Blackhole.binary_eccentricity_enhancement(Float(a[0]))) }),
        "merger_time_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.binary_merger_time_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.binary_merger_time_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "stellar_hardening_time_yr": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.binary_stellar_hardening_time_yr(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.binary_stellar_hardening_time_yr(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "background_characteristic_strain": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.gw_background_characteristic_strain(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.gw_background_characteristic_strain(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "gw_frequency_hz": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.gw_gw_frequency_hz(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.gw_gw_frequency_hz(Float(a[0]), Float(a[1]))) }),
        "hellings_downs": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.gw_hellings_downs(a[0]) },
            float: { mode, a in Double(try Blackhole.gw_hellings_downs(Float(a[0]))) }),
        "strain_amplitude_face_on": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.gw_strain_amplitude_face_on(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.gw_strain_amplitude_face_on(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "final_mass_fraction": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.remnant_final_mass_fraction(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.remnant_final_mass_fraction(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "final_spin": ReplayCall(
            inputs: 6,
            double: { mode, a in try Blackhole.remnant_final_spin(a[0], a[1], a[2], a[3], a[4], a[5]) },
            float: { mode, a in Double(try Blackhole.remnant_final_spin(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]), Float(a[5]))) }),
        "final_spin_aligned": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.remnant_final_spin_aligned(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.remnant_final_spin_aligned(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "qnm_frequency_hz": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.remnant_qnm_frequency_hz(mode, a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.remnant_qnm_frequency_hz(mode, Float(a[0]), Float(a[1]))) }),
        "qnm_quality_factor": ReplayCall(
            inputs: 1,
            double: { mode, a in try Blackhole.remnant_qnm_quality_factor(mode, a[0]) },
            float: { mode, a in Double(try Blackhole.remnant_qnm_quality_factor(mode, Float(a[0]))) }),
        "recoil_speed_km_s": ReplayCall(
            inputs: 7,
            double: { mode, a in try Blackhole.remnant_recoil_speed_km_s(a[0], a[1], a[2], a[3], a[4], a[5], a[6]) },
            float: { mode, a in Double(try Blackhole.remnant_recoil_speed_km_s(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]), Float(a[5]), Float(a[6]))) }),
        "eccentric_anomaly_rad": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.orbit_eccentric_anomaly_rad(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.orbit_eccentric_anomaly_rad(Float(a[0]), Float(a[1]))) }),
        "orbital_period_yr": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.orbit_orbital_period_yr(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.orbit_orbital_period_yr(Float(a[0]), Float(a[1]))) }),
        "radial_velocity_km_s": ReplayCall(
            inputs: 6,
            double: { mode, a in try Blackhole.orbit_radial_velocity_km_s(a[0], a[1], a[2], a[3], a[4], a[5]) },
            float: { mode, a in Double(try Blackhole.orbit_radial_velocity_km_s(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]), Float(a[5]))) }),
        "relativistic_redshift": ReplayCall(
            inputs: 4,
            double: { mode, a in try Blackhole.orbit_relativistic_redshift(a[0], a[1], a[2], a[3]) },
            float: { mode, a in Double(try Blackhole.orbit_relativistic_redshift(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]))) }),
        "roemer_delay_s": ReplayCall(
            inputs: 5,
            double: { mode, a in try Blackhole.orbit_roemer_delay_s(a[0], a[1], a[2], a[3], a[4]) },
            float: { mode, a in Double(try Blackhole.orbit_roemer_delay_s(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]))) }),
        "schwarzschild_precession_rad": ReplayCall(
            inputs: 3,
            double: { mode, a in try Blackhole.orbit_schwarzschild_precession_rad(a[0], a[1], a[2]) },
            float: { mode, a in Double(try Blackhole.orbit_schwarzschild_precession_rad(Float(a[0]), Float(a[1]), Float(a[2]))) }),
        "shapiro_delay_s": ReplayCall(
            inputs: 5,
            double: { mode, a in try Blackhole.orbit_shapiro_delay_s(a[0], a[1], a[2], a[3], a[4]) },
            float: { mode, a in Double(try Blackhole.orbit_shapiro_delay_s(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]))) }),
        "sky_offset_east_arcsec": ReplayCall(
            inputs: 6,
            double: { mode, a in try Blackhole.orbit_sky_offset_east_arcsec(a[0], a[1], a[2], a[3], a[4], a[5]) },
            float: { mode, a in Double(try Blackhole.orbit_sky_offset_east_arcsec(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]), Float(a[5]))) }),
        "sky_offset_north_arcsec": ReplayCall(
            inputs: 6,
            double: { mode, a in try Blackhole.orbit_sky_offset_north_arcsec(a[0], a[1], a[2], a[3], a[4], a[5]) },
            float: { mode, a in Double(try Blackhole.orbit_sky_offset_north_arcsec(Float(a[0]), Float(a[1]), Float(a[2]), Float(a[3]), Float(a[4]), Float(a[5]))) }),
        "true_anomaly_rad": ReplayCall(
            inputs: 2,
            double: { mode, a in try Blackhole.orbit_true_anomaly_rad(a[0], a[1]) },
            float: { mode, a in Double(try Blackhole.orbit_true_anomaly_rad(Float(a[0]), Float(a[1]))) }),
    ]
}
