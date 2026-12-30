! Written by tools/gen_fortran.py from capi/include/ricemath_blackhole.h. Do not edit.
module rmb_dispatch
  use, intrinsic :: iso_c_binding
  use rmb_core
  use rmb_functions
  implicit none
  private
  public :: rmb_names, rmb_arity, rmb_arg_names, rmb_call_plain, rmb_call_u

  integer, parameter, public :: rmb_function_count = 62
contains

  subroutine rmb_names(list)
    character(len=*), intent(out) :: list(:)
    list(1) = "kerr_gravitational_radius"
    list(2) = "kerr_horizon_radius_rg"
    list(3) = "kerr_isco_efficiency"
    list(4) = "kerr_isco_radius_rg"
    list(5) = "kerr_orbit_specific_energy"
    list(6) = "kerr_orbital_frequency_hz"
    list(7) = "kerr_photon_orbit_radius_rg"
    list(8) = "kerr_radial_epicyclic_frequency_hz"
    list(9) = "kerr_spin_from_isco_efficiency"
    list(10) = "kerr_vertical_epicyclic_frequency_hz"
    list(11) = "accretion_bondi_accretion_rate_msun_yr"
    list(12) = "accretion_bondi_eigenvalue"
    list(13) = "accretion_bondi_hoyle_lyttleton_rate_msun_yr"
    list(14) = "accretion_bondi_radius"
    list(15) = "accretion_disc_viscous_time_yr"
    list(16) = "accretion_eddington_accretion_rate_msun_yr"
    list(17) = "accretion_eddington_luminosity_erg_s"
    list(18) = "accretion_thin_disc_flux"
    list(19) = "accretion_thin_disc_temperature"
    list(20) = "accretion_toomre_q_gas"
    list(21) = "winds_energy_driven_outflow_speed_km_s"
    list(22) = "winds_energy_driven_shell_speed_km_s"
    list(23) = "winds_momentum_driven_critical_mass_msun"
    list(24) = "subgrid_black_hole_growth_rate_msun_yr"
    list(25) = "subgrid_capped_bondi_rate_msun_yr"
    list(26) = "subgrid_density_boost_factor"
    list(27) = "subgrid_rotation_limited_accretion_factor"
    list(28) = "subgrid_thermal_feedback_power_erg_s"
    list(29) = "tde_debris_energy_spread"
    list(30) = "tde_fallback_rate_msun_yr"
    list(31) = "tde_fallback_time_yr"
    list(32) = "tde_hills_mass_msun"
    list(33) = "tde_peak_fallback_eddington_ratio"
    list(34) = "tde_peak_fallback_rate_msun_yr"
    list(35) = "tde_penetration_factor"
    list(36) = "tde_super_eddington_end_time_yr"
    list(37) = "tde_tidal_radius"
    list(38) = "tde_tidal_radius_rg"
    list(39) = "binary_chirp_mass_msun"
    list(40) = "binary_eccentricity_enhancement"
    list(41) = "binary_merger_time_yr"
    list(42) = "binary_stellar_hardening_time_yr"
    list(43) = "gw_background_characteristic_strain"
    list(44) = "gw_gw_frequency_hz"
    list(45) = "gw_hellings_downs"
    list(46) = "gw_strain_amplitude_face_on"
    list(47) = "remnant_final_mass_fraction"
    list(48) = "remnant_final_spin"
    list(49) = "remnant_final_spin_aligned"
    list(50) = "remnant_qnm_frequency_hz"
    list(51) = "remnant_qnm_quality_factor"
    list(52) = "remnant_recoil_speed_km_s"
    list(53) = "orbit_eccentric_anomaly_rad"
    list(54) = "orbit_orbital_period_yr"
    list(55) = "orbit_radial_velocity_km_s"
    list(56) = "orbit_relativistic_redshift"
    list(57) = "orbit_roemer_delay_s"
    list(58) = "orbit_schwarzschild_precession_rad"
    list(59) = "orbit_shapiro_delay_s"
    list(60) = "orbit_sky_offset_east_arcsec"
    list(61) = "orbit_sky_offset_north_arcsec"
    list(62) = "orbit_true_anomaly_rad"
  end subroutine rmb_names

  function rmb_arity(name) result(n)
    character(len=*), intent(in) :: name
    integer :: n
    select case (name)
    case ("kerr_gravitational_radius"); n = 1
    case ("kerr_horizon_radius_rg"); n = 1
    case ("kerr_isco_efficiency"); n = 1
    case ("kerr_isco_radius_rg"); n = 1
    case ("kerr_orbit_specific_energy"); n = 2
    case ("kerr_orbital_frequency_hz"); n = 3
    case ("kerr_photon_orbit_radius_rg"); n = 1
    case ("kerr_radial_epicyclic_frequency_hz"); n = 3
    case ("kerr_spin_from_isco_efficiency"); n = 1
    case ("kerr_vertical_epicyclic_frequency_hz"); n = 3
    case ("accretion_bondi_accretion_rate_msun_yr"); n = 4
    case ("accretion_bondi_eigenvalue"); n = 1
    case ("accretion_bondi_hoyle_lyttleton_rate_msun_yr"); n = 4
    case ("accretion_bondi_radius"); n = 2
    case ("accretion_disc_viscous_time_yr"); n = 4
    case ("accretion_eddington_accretion_rate_msun_yr"); n = 1
    case ("accretion_eddington_luminosity_erg_s"); n = 1
    case ("accretion_thin_disc_flux"); n = 4
    case ("accretion_thin_disc_temperature"); n = 4
    case ("accretion_toomre_q_gas"); n = 3
    case ("winds_energy_driven_outflow_speed_km_s"); n = 4
    case ("winds_energy_driven_shell_speed_km_s"); n = 3
    case ("winds_momentum_driven_critical_mass_msun"); n = 2
    case ("subgrid_black_hole_growth_rate_msun_yr"); n = 1
    case ("subgrid_capped_bondi_rate_msun_yr"); n = 5
    case ("subgrid_density_boost_factor"); n = 1
    case ("subgrid_rotation_limited_accretion_factor"); n = 3
    case ("subgrid_thermal_feedback_power_erg_s"); n = 1
    case ("tde_debris_energy_spread"); n = 3
    case ("tde_fallback_rate_msun_yr"); n = 4
    case ("tde_fallback_time_yr"); n = 3
    case ("tde_hills_mass_msun"); n = 2
    case ("tde_peak_fallback_eddington_ratio"); n = 3
    case ("tde_peak_fallback_rate_msun_yr"); n = 3
    case ("tde_penetration_factor"); n = 4
    case ("tde_super_eddington_end_time_yr"); n = 3
    case ("tde_tidal_radius"); n = 3
    case ("tde_tidal_radius_rg"); n = 3
    case ("binary_chirp_mass_msun"); n = 2
    case ("binary_eccentricity_enhancement"); n = 1
    case ("binary_merger_time_yr"); n = 4
    case ("binary_stellar_hardening_time_yr"); n = 4
    case ("gw_background_characteristic_strain"); n = 4
    case ("gw_gw_frequency_hz"); n = 2
    case ("gw_hellings_downs"); n = 1
    case ("gw_strain_amplitude_face_on"); n = 3
    case ("remnant_final_mass_fraction"); n = 3
    case ("remnant_final_spin"); n = 6
    case ("remnant_final_spin_aligned"); n = 3
    case ("remnant_qnm_frequency_hz"); n = 2
    case ("remnant_qnm_quality_factor"); n = 1
    case ("remnant_recoil_speed_km_s"); n = 7
    case ("orbit_eccentric_anomaly_rad"); n = 2
    case ("orbit_orbital_period_yr"); n = 2
    case ("orbit_radial_velocity_km_s"); n = 6
    case ("orbit_relativistic_redshift"); n = 4
    case ("orbit_roemer_delay_s"); n = 5
    case ("orbit_schwarzschild_precession_rad"); n = 3
    case ("orbit_shapiro_delay_s"); n = 5
    case ("orbit_sky_offset_east_arcsec"); n = 6
    case ("orbit_sky_offset_north_arcsec"); n = 6
    case ("orbit_true_anomaly_rad"); n = 2
    case default; n = -1
    end select
  end function rmb_arity

  function rmb_arg_names(name) result(text)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: text
    select case (name)
    case ("kerr_gravitational_radius")
      text = "mass_msun"
    case ("kerr_horizon_radius_rg")
      text = "spin"
    case ("kerr_isco_efficiency")
      text = "spin"
    case ("kerr_isco_radius_rg")
      text = "spin"
    case ("kerr_orbit_specific_energy")
      text = "spin radius_rg"
    case ("kerr_orbital_frequency_hz")
      text = "mass_msun spin radius_rg"
    case ("kerr_photon_orbit_radius_rg")
      text = "spin"
    case ("kerr_radial_epicyclic_frequency_hz")
      text = "mass_msun spin radius_rg"
    case ("kerr_spin_from_isco_efficiency")
      text = "efficiency"
    case ("kerr_vertical_epicyclic_frequency_hz")
      text = "mass_msun spin radius_rg"
    case ("accretion_bondi_accretion_rate_msun_yr")
      text = "mass_msun density sound_speed adiabatic_index"
    case ("accretion_bondi_eigenvalue")
      text = "adiabatic_index"
    case ("accretion_bondi_hoyle_lyttleton_rate_msun_yr")
      text = "mass_msun density sound_speed relative_speed"
    case ("accretion_bondi_radius")
      text = "mass_msun sound_speed"
    case ("accretion_disc_viscous_time_yr")
      text = "mass_msun radius_rg viscosity_alpha aspect_ratio"
    case ("accretion_eddington_accretion_rate_msun_yr")
      text = "mass_msun"
    case ("accretion_eddington_luminosity_erg_s")
      text = "mass_msun"
    case ("accretion_thin_disc_flux")
      text = "mass_msun accretion_rate_msun_yr radius_rg inner_radius_rg"
    case ("accretion_thin_disc_temperature")
      text = "mass_msun accretion_rate_msun_yr radius_rg inner_radius_rg"
    case ("accretion_toomre_q_gas")
      text = "sound_speed epicyclic_frequency surface_density"
    case ("winds_energy_driven_outflow_speed_km_s")
      text = "velocity_dispersion_km_s eddington_ratio gas_fraction_ratio adiabatic_index"
    case ("winds_energy_driven_shell_speed_km_s")
      text = "velocity_dispersion_km_s eddington_ratio gas_fraction_ratio"
    case ("winds_momentum_driven_critical_mass_msun")
      text = "velocity_dispersion_km_s gas_fraction"
    case ("subgrid_black_hole_growth_rate_msun_yr")
      text = "accretion_rate_msun_yr"
    case ("subgrid_capped_bondi_rate_msun_yr")
      text = "mass_msun density sound_speed relative_speed boost_factor"
    case ("subgrid_density_boost_factor")
      text = "hydrogen_density_cm3"
    case ("subgrid_rotation_limited_accretion_factor")
      text = "sound_speed rotation_speed viscosity_parameter"
    case ("subgrid_thermal_feedback_power_erg_s")
      text = "accretion_rate_msun_yr"
    case ("tde_debris_energy_spread")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_fallback_rate_msun_yr")
      text = "time_yr mass_msun star_mass_msun star_radius_rsun"
    case ("tde_fallback_time_yr")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_hills_mass_msun")
      text = "star_mass_msun star_radius_rsun"
    case ("tde_peak_fallback_eddington_ratio")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_peak_fallback_rate_msun_yr")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_penetration_factor")
      text = "mass_msun star_mass_msun star_radius_rsun pericentre_radius"
    case ("tde_super_eddington_end_time_yr")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_tidal_radius")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("tde_tidal_radius_rg")
      text = "mass_msun star_mass_msun star_radius_rsun"
    case ("binary_chirp_mass_msun")
      text = "mass1_msun mass2_msun"
    case ("binary_eccentricity_enhancement")
      text = "eccentricity"
    case ("binary_merger_time_yr")
      text = "mass1_msun mass2_msun semi_major_axis_pc eccentricity"
    case ("binary_stellar_hardening_time_yr")
      text = "semi_major_axis_pc stellar_density_msun_pc3 velocity_dispersion_km_s hardening_rate"
    case ("gw_background_characteristic_strain")
      text = "frequency_hz amplitude reference_frequency_hz spectral_exponent"
    case ("gw_gw_frequency_hz")
      text = "orbital_period_yr redshift"
    case ("gw_hellings_downs")
      text = "separation_rad"
    case ("gw_strain_amplitude_face_on")
      text = "chirp_mass_msun gw_frequency_hz distance_mpc"
    case ("remnant_final_mass_fraction")
      text = "mass_ratio spin1_parallel spin2_parallel"
    case ("remnant_final_spin")
      text = "mass_ratio spin1 spin2 tilt1_rad tilt2_rad delta_phi_rad"
    case ("remnant_final_spin_aligned")
      text = "mass_ratio spin1_parallel spin2_parallel"
    case ("remnant_qnm_frequency_hz")
      text = "mass_final_msun spin_final"
    case ("remnant_qnm_quality_factor")
      text = "spin_final"
    case ("remnant_recoil_speed_km_s")
      text = "mass_ratio spin1 spin2 tilt1_rad tilt2_rad delta_phi_rad phase_rad"
    case ("orbit_eccentric_anomaly_rad")
      text = "mean_anomaly_rad eccentricity"
    case ("orbit_orbital_period_yr")
      text = "mass_msun semi_major_axis_au"
    case ("orbit_radial_velocity_km_s")
      text = "mass_msun semi_major_axis_au eccentricity inclination_rad pericentre_rad eccentric_anomaly_rad"
    case ("orbit_relativistic_redshift")
      text = "mass_msun semi_major_axis_au eccentricity eccentric_anomaly_rad"
    case ("orbit_roemer_delay_s")
      text = "semi_major_axis_au eccentricity inclination_rad pericentre_rad eccentric_anomaly_rad"
    case ("orbit_schwarzschild_precession_rad")
      text = "mass_msun semi_major_axis_au eccentricity"
    case ("orbit_shapiro_delay_s")
      text = "mass_msun eccentricity inclination_rad pericentre_rad eccentric_anomaly_rad"
    case ("orbit_sky_offset_east_arcsec")
      text = "semi_major_axis_arcsec eccentricity inclination_rad node_rad pericentre_rad eccentric_anomaly_rad"
    case ("orbit_sky_offset_north_arcsec")
      text = "semi_major_axis_arcsec eccentricity inclination_rad node_rad pericentre_rad eccentric_anomaly_rad"
    case ("orbit_true_anomaly_rad")
      text = "eccentric_anomaly_rad eccentricity"
    case default; text = ""
    end select
  end function rmb_arg_names

  subroutine rmb_call_plain(name, mode, x, value, stat, errmsg)
    character(len=*), intent(in) :: name, mode
    real(dp), intent(in) :: x(:)
    real(dp), intent(out) :: value
    integer, intent(out) :: stat
    character(len=*), intent(out) :: errmsg
    select case (name)
    case ("kerr_gravitational_radius")
      value = kerr_gravitational_radius(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_horizon_radius_rg")
      value = kerr_horizon_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_isco_efficiency")
      value = kerr_isco_efficiency(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_isco_radius_rg")
      value = kerr_isco_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_orbit_specific_energy")
      value = kerr_orbit_specific_energy(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("kerr_orbital_frequency_hz")
      value = kerr_orbital_frequency_hz(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("kerr_photon_orbit_radius_rg")
      value = kerr_photon_orbit_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_radial_epicyclic_frequency_hz")
      value = kerr_radial_epicyclic_frequency_hz(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("kerr_spin_from_isco_efficiency")
      value = kerr_spin_from_isco_efficiency(x(1), stat=stat, errmsg=errmsg)
    case ("kerr_vertical_epicyclic_frequency_hz")
      value = kerr_vertical_epicyclic_frequency_hz(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("accretion_bondi_accretion_rate_msun_yr")
      value = accretion_bondi_accretion_rate_msun_yr(x(1), x(2), x(3), x(4), stat=stat, &
      errmsg=errmsg)
    case ("accretion_bondi_eigenvalue")
      value = accretion_bondi_eigenvalue(x(1), stat=stat, errmsg=errmsg)
    case ("accretion_bondi_hoyle_lyttleton_rate_msun_yr")
      value = accretion_bondi_hoyle_lyttleton_rate_msun_yr(x(1), x(2), x(3), x(4), stat=stat, &
      errmsg=errmsg)
    case ("accretion_bondi_radius")
      value = accretion_bondi_radius(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("accretion_disc_viscous_time_yr")
      value = accretion_disc_viscous_time_yr(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("accretion_eddington_accretion_rate_msun_yr")
      value = accretion_eddington_accretion_rate_msun_yr(x(1), stat=stat, errmsg=errmsg)
    case ("accretion_eddington_luminosity_erg_s")
      value = accretion_eddington_luminosity_erg_s(x(1), stat=stat, errmsg=errmsg)
    case ("accretion_thin_disc_flux")
      value = accretion_thin_disc_flux(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("accretion_thin_disc_temperature")
      value = accretion_thin_disc_temperature(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("accretion_toomre_q_gas")
      value = accretion_toomre_q_gas(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("winds_energy_driven_outflow_speed_km_s")
      value = winds_energy_driven_outflow_speed_km_s(x(1), x(2), x(3), x(4), stat=stat, &
      errmsg=errmsg)
    case ("winds_energy_driven_shell_speed_km_s")
      value = winds_energy_driven_shell_speed_km_s(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("winds_momentum_driven_critical_mass_msun")
      value = winds_momentum_driven_critical_mass_msun(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("subgrid_black_hole_growth_rate_msun_yr")
      value = subgrid_black_hole_growth_rate_msun_yr(x(1), stat=stat, errmsg=errmsg)
    case ("subgrid_capped_bondi_rate_msun_yr")
      value = subgrid_capped_bondi_rate_msun_yr(x(1), x(2), x(3), x(4), x(5), stat=stat, &
      errmsg=errmsg)
    case ("subgrid_density_boost_factor")
      value = subgrid_density_boost_factor(x(1), stat=stat, errmsg=errmsg)
    case ("subgrid_rotation_limited_accretion_factor")
      value = subgrid_rotation_limited_accretion_factor(x(1), x(2), x(3), stat=stat, &
      errmsg=errmsg)
    case ("subgrid_thermal_feedback_power_erg_s")
      value = subgrid_thermal_feedback_power_erg_s(x(1), stat=stat, errmsg=errmsg)
    case ("tde_debris_energy_spread")
      value = tde_debris_energy_spread(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_fallback_rate_msun_yr")
      value = tde_fallback_rate_msun_yr(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("tde_fallback_time_yr")
      value = tde_fallback_time_yr(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_hills_mass_msun")
      value = tde_hills_mass_msun(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("tde_peak_fallback_eddington_ratio")
      value = tde_peak_fallback_eddington_ratio(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_peak_fallback_rate_msun_yr")
      value = tde_peak_fallback_rate_msun_yr(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_penetration_factor")
      value = tde_penetration_factor(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("tde_super_eddington_end_time_yr")
      value = tde_super_eddington_end_time_yr(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_tidal_radius")
      value = tde_tidal_radius(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("tde_tidal_radius_rg")
      value = tde_tidal_radius_rg(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("binary_chirp_mass_msun")
      value = binary_chirp_mass_msun(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("binary_eccentricity_enhancement")
      value = binary_eccentricity_enhancement(x(1), stat=stat, errmsg=errmsg)
    case ("binary_merger_time_yr")
      value = binary_merger_time_yr(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("binary_stellar_hardening_time_yr")
      value = binary_stellar_hardening_time_yr(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("gw_background_characteristic_strain")
      value = gw_background_characteristic_strain(x(1), x(2), x(3), x(4), stat=stat, &
      errmsg=errmsg)
    case ("gw_gw_frequency_hz")
      value = gw_gw_frequency_hz(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("gw_hellings_downs")
      value = gw_hellings_downs(x(1), stat=stat, errmsg=errmsg)
    case ("gw_strain_amplitude_face_on")
      value = gw_strain_amplitude_face_on(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("remnant_final_mass_fraction")
      value = remnant_final_mass_fraction(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("remnant_final_spin")
      value = remnant_final_spin(x(1), x(2), x(3), x(4), x(5), x(6), stat=stat, errmsg=errmsg)
    case ("remnant_final_spin_aligned")
      value = remnant_final_spin_aligned(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("remnant_qnm_frequency_hz")
      value = remnant_qnm_frequency_hz(mode, x(1), x(2), stat=stat, errmsg=errmsg)
    case ("remnant_qnm_quality_factor")
      value = remnant_qnm_quality_factor(mode, x(1), stat=stat, errmsg=errmsg)
    case ("remnant_recoil_speed_km_s")
      value = remnant_recoil_speed_km_s(x(1), x(2), x(3), x(4), x(5), x(6), x(7), stat=stat, &
      errmsg=errmsg)
    case ("orbit_eccentric_anomaly_rad")
      value = orbit_eccentric_anomaly_rad(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("orbit_orbital_period_yr")
      value = orbit_orbital_period_yr(x(1), x(2), stat=stat, errmsg=errmsg)
    case ("orbit_radial_velocity_km_s")
      value = orbit_radial_velocity_km_s(x(1), x(2), x(3), x(4), x(5), x(6), stat=stat, &
      errmsg=errmsg)
    case ("orbit_relativistic_redshift")
      value = orbit_relativistic_redshift(x(1), x(2), x(3), x(4), stat=stat, errmsg=errmsg)
    case ("orbit_roemer_delay_s")
      value = orbit_roemer_delay_s(x(1), x(2), x(3), x(4), x(5), stat=stat, errmsg=errmsg)
    case ("orbit_schwarzschild_precession_rad")
      value = orbit_schwarzschild_precession_rad(x(1), x(2), x(3), stat=stat, errmsg=errmsg)
    case ("orbit_shapiro_delay_s")
      value = orbit_shapiro_delay_s(x(1), x(2), x(3), x(4), x(5), stat=stat, errmsg=errmsg)
    case ("orbit_sky_offset_east_arcsec")
      value = orbit_sky_offset_east_arcsec(x(1), x(2), x(3), x(4), x(5), x(6), stat=stat, &
      errmsg=errmsg)
    case ("orbit_sky_offset_north_arcsec")
      value = orbit_sky_offset_north_arcsec(x(1), x(2), x(3), x(4), x(5), x(6), stat=stat, &
      errmsg=errmsg)
    case ("orbit_true_anomaly_rad")
      value = orbit_true_anomaly_rad(x(1), x(2), stat=stat, errmsg=errmsg)
    case default
      stat = -1
      errmsg = "unknown function"
    end select
  end subroutine rmb_call_plain

  subroutine rmb_call_u(name, mode, x, sd, value, stat, errmsg)
    character(len=*), intent(in) :: name, mode
    real(dp), intent(in) :: x(:)
    real(dp), intent(in) :: sd(:)
    type(uncertain), intent(out) :: value
    integer, intent(out) :: stat
    character(len=*), intent(out) :: errmsg
    select case (name)
    case ("kerr_gravitational_radius")
      value = kerr_gravitational_radius(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_horizon_radius_rg")
      value = kerr_horizon_radius_rg(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_isco_efficiency")
      value = kerr_isco_efficiency(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_isco_radius_rg")
      value = kerr_isco_radius_rg(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_orbit_specific_energy")
      value = kerr_orbit_specific_energy(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("kerr_orbital_frequency_hz")
      value = kerr_orbital_frequency_hz(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("kerr_photon_orbit_radius_rg")
      value = kerr_photon_orbit_radius_rg(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_radial_epicyclic_frequency_hz")
      value = kerr_radial_epicyclic_frequency_hz(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("kerr_spin_from_isco_efficiency")
      value = kerr_spin_from_isco_efficiency(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("kerr_vertical_epicyclic_frequency_hz")
      value = kerr_vertical_epicyclic_frequency_hz(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("accretion_bondi_accretion_rate_msun_yr")
      value = accretion_bondi_accretion_rate_msun_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("accretion_bondi_eigenvalue")
      value = accretion_bondi_eigenvalue(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("accretion_bondi_hoyle_lyttleton_rate_msun_yr")
      value = accretion_bondi_hoyle_lyttleton_rate_msun_yr(measured(x(1), sd(1)), &
      measured(x(2), sd(2)), measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, &
      errmsg=errmsg)
    case ("accretion_bondi_radius")
      value = accretion_bondi_radius(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("accretion_disc_viscous_time_yr")
      value = accretion_disc_viscous_time_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("accretion_eddington_accretion_rate_msun_yr")
      value = accretion_eddington_accretion_rate_msun_yr(measured(x(1), sd(1)), stat=stat, &
      errmsg=errmsg)
    case ("accretion_eddington_luminosity_erg_s")
      value = accretion_eddington_luminosity_erg_s(measured(x(1), sd(1)), stat=stat, &
      errmsg=errmsg)
    case ("accretion_thin_disc_flux")
      value = accretion_thin_disc_flux(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("accretion_thin_disc_temperature")
      value = accretion_thin_disc_temperature(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("accretion_toomre_q_gas")
      value = accretion_toomre_q_gas(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("winds_energy_driven_outflow_speed_km_s")
      value = winds_energy_driven_outflow_speed_km_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("winds_energy_driven_shell_speed_km_s")
      value = winds_energy_driven_shell_speed_km_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("winds_momentum_driven_critical_mass_msun")
      value = winds_momentum_driven_critical_mass_msun(measured(x(1), sd(1)), &
      measured(x(2), sd(2)), stat=stat, errmsg=errmsg)
    case ("subgrid_black_hole_growth_rate_msun_yr")
      value = subgrid_black_hole_growth_rate_msun_yr(measured(x(1), sd(1)), stat=stat, &
      errmsg=errmsg)
    case ("subgrid_capped_bondi_rate_msun_yr")
      value = subgrid_capped_bondi_rate_msun_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), stat=stat, &
      errmsg=errmsg)
    case ("subgrid_density_boost_factor")
      value = subgrid_density_boost_factor(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("subgrid_rotation_limited_accretion_factor")
      value = subgrid_rotation_limited_accretion_factor(measured(x(1), sd(1)), &
      measured(x(2), sd(2)), measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("subgrid_thermal_feedback_power_erg_s")
      value = subgrid_thermal_feedback_power_erg_s(measured(x(1), sd(1)), stat=stat, &
      errmsg=errmsg)
    case ("tde_debris_energy_spread")
      value = tde_debris_energy_spread(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_fallback_rate_msun_yr")
      value = tde_fallback_rate_msun_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("tde_fallback_time_yr")
      value = tde_fallback_time_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_hills_mass_msun")
      value = tde_hills_mass_msun(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("tde_peak_fallback_eddington_ratio")
      value = tde_peak_fallback_eddington_ratio(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_peak_fallback_rate_msun_yr")
      value = tde_peak_fallback_rate_msun_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_penetration_factor")
      value = tde_penetration_factor(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("tde_super_eddington_end_time_yr")
      value = tde_super_eddington_end_time_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_tidal_radius")
      value = tde_tidal_radius(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("tde_tidal_radius_rg")
      value = tde_tidal_radius_rg(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("binary_chirp_mass_msun")
      value = binary_chirp_mass_msun(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("binary_eccentricity_enhancement")
      value = binary_eccentricity_enhancement(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("binary_merger_time_yr")
      value = binary_merger_time_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("binary_stellar_hardening_time_yr")
      value = binary_stellar_hardening_time_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("gw_background_characteristic_strain")
      value = gw_background_characteristic_strain(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("gw_gw_frequency_hz")
      value = gw_gw_frequency_hz(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("gw_hellings_downs")
      value = gw_hellings_downs(measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("gw_strain_amplitude_face_on")
      value = gw_strain_amplitude_face_on(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("remnant_final_mass_fraction")
      value = remnant_final_mass_fraction(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("remnant_final_spin")
      value = remnant_final_spin(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), measured(x(6), sd(6)), &
      stat=stat, errmsg=errmsg)
    case ("remnant_final_spin_aligned")
      value = remnant_final_spin_aligned(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("remnant_qnm_frequency_hz")
      value = remnant_qnm_frequency_hz(mode, measured(x(1), sd(1)), measured(x(2), sd(2)), &
      stat=stat, errmsg=errmsg)
    case ("remnant_qnm_quality_factor")
      value = remnant_qnm_quality_factor(mode, measured(x(1), sd(1)), stat=stat, errmsg=errmsg)
    case ("remnant_recoil_speed_km_s")
      value = remnant_recoil_speed_km_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), measured(x(6), sd(6)), &
      measured(x(7), sd(7)), stat=stat, errmsg=errmsg)
    case ("orbit_eccentric_anomaly_rad")
      value = orbit_eccentric_anomaly_rad(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("orbit_orbital_period_yr")
      value = orbit_orbital_period_yr(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case ("orbit_radial_velocity_km_s")
      value = orbit_radial_velocity_km_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), measured(x(6), sd(6)), &
      stat=stat, errmsg=errmsg)
    case ("orbit_relativistic_redshift")
      value = orbit_relativistic_redshift(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), stat=stat, errmsg=errmsg)
    case ("orbit_roemer_delay_s")
      value = orbit_roemer_delay_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), stat=stat, &
      errmsg=errmsg)
    case ("orbit_schwarzschild_precession_rad")
      value = orbit_schwarzschild_precession_rad(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), stat=stat, errmsg=errmsg)
    case ("orbit_shapiro_delay_s")
      value = orbit_shapiro_delay_s(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), stat=stat, &
      errmsg=errmsg)
    case ("orbit_sky_offset_east_arcsec")
      value = orbit_sky_offset_east_arcsec(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), measured(x(6), sd(6)), &
      stat=stat, errmsg=errmsg)
    case ("orbit_sky_offset_north_arcsec")
      value = orbit_sky_offset_north_arcsec(measured(x(1), sd(1)), measured(x(2), sd(2)), &
      measured(x(3), sd(3)), measured(x(4), sd(4)), measured(x(5), sd(5)), measured(x(6), sd(6)), &
      stat=stat, errmsg=errmsg)
    case ("orbit_true_anomaly_rad")
      value = orbit_true_anomaly_rad(measured(x(1), sd(1)), measured(x(2), sd(2)), stat=stat, &
      errmsg=errmsg)
    case default
      stat = -1
      errmsg = "unknown function"
    end select
  end subroutine rmb_call_u

end module rmb_dispatch
