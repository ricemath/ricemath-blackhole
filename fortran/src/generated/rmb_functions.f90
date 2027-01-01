! Written by tools/gen_fortran.py from capi/include/ricemath_blackhole.h. Do not edit.
module rmb_functions
  use, intrinsic :: iso_c_binding
  use rmb_kinds
  use rmb_core
  implicit none
  private
  public :: measured, uncertain

  public :: batch_horizon_radius_rg
  public :: batch_isco_radius_rg
  public :: batch_photon_orbit_radius_rg
  public :: batch_isco_efficiency
  public :: batch_orbital_frequency_hz_with
  public :: batch_gw_frequency_hz_with
  public :: batch_strain_amplitude_face_on_with
  interface
    function c_kerr_gravitational_radius(mass_msun, out, &
      detail) bind(c, name="rm_blackhole_kerr_gravitational_radius") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_gravitational_radius
    function c_kerr_gravitational_radius_with(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_kerr_gravitational_radius_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_gravitational_radius_with
    function c_kerr_gravitational_radius_u(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_kerr_gravitational_radius_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_gravitational_radius_u
    function c_kerr_gravitational_radius_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_gravitational_radius_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_gravitational_radius_propagate
    function c_kerr_horizon_radius_rg(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_horizon_radius_rg") result(st)
      import
      real(c_double), value :: spin
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_horizon_radius_rg
    function c_kerr_horizon_radius_rg_u(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_horizon_radius_rg_u") result(st)
      import
      type(c_measured), value :: spin
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_horizon_radius_rg_u
    function c_kerr_horizon_radius_rg_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_horizon_radius_rg_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_horizon_radius_rg_propagate
    function c_kerr_isco_efficiency(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_efficiency") result(st)
      import
      real(c_double), value :: spin
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_efficiency
    function c_kerr_isco_efficiency_u(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_efficiency_u") result(st)
      import
      type(c_measured), value :: spin
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_efficiency_u
    function c_kerr_isco_efficiency_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_efficiency_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_efficiency_propagate
    function c_kerr_isco_radius_rg(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_radius_rg") result(st)
      import
      real(c_double), value :: spin
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_radius_rg
    function c_kerr_isco_radius_rg_u(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_radius_rg_u") result(st)
      import
      type(c_measured), value :: spin
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_radius_rg_u
    function c_kerr_isco_radius_rg_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_isco_radius_rg_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_isco_radius_rg_propagate
    function c_kerr_orbit_specific_energy(spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbit_specific_energy") result(st)
      import
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbit_specific_energy
    function c_kerr_orbit_specific_energy_u(spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbit_specific_energy_u") result(st)
      import
      type(c_measured), value :: spin
      type(c_measured), value :: radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbit_specific_energy_u
    function c_kerr_orbit_specific_energy_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbit_specific_energy_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbit_specific_energy_propagate
    function c_kerr_orbital_frequency_hz(mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbital_frequency_hz") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbital_frequency_hz
    function c_kerr_orbital_frequency_hz_with(settings, mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbital_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbital_frequency_hz_with
    function c_kerr_orbital_frequency_hz_u(settings, mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbital_frequency_hz_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: spin
      type(c_measured), value :: radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbital_frequency_hz_u
    function c_kerr_orbital_frequency_hz_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_orbital_frequency_hz_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_orbital_frequency_hz_propagate
    function c_kerr_photon_orbit_radius_rg(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_photon_orbit_radius_rg") result(st)
      import
      real(c_double), value :: spin
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_photon_orbit_radius_rg
    function c_kerr_photon_orbit_radius_rg_u(spin, out, &
      detail) bind(c, name="rm_blackhole_kerr_photon_orbit_radius_rg_u") result(st)
      import
      type(c_measured), value :: spin
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_photon_orbit_radius_rg_u
    function c_kerr_photon_orbit_radius_rg_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_photon_orbit_radius_rg_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_photon_orbit_radius_rg_propagate
    function c_kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_radial_epicyclic_frequency_hz") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_radial_epicyclic_frequency_hz
    function c_kerr_radial_epicyclic_frequency_hz_with(settings, mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_radial_epicyclic_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_radial_epicyclic_frequency_hz_with
    function c_kerr_radial_epicyclic_frequency_hz_u(settings, mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_radial_epicyclic_frequency_hz_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: spin
      type(c_measured), value :: radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_radial_epicyclic_frequency_hz_u
    function c_kerr_radial_epicyclic_frequency_hz_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_radial_epicyclic_frequency_hz_propagate
    function c_kerr_spin_from_isco_efficiency(efficiency, out, &
      detail) bind(c, name="rm_blackhole_kerr_spin_from_isco_efficiency") result(st)
      import
      real(c_double), value :: efficiency
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_spin_from_isco_efficiency
    function c_kerr_spin_from_isco_efficiency_u(efficiency, out, &
      detail) bind(c, name="rm_blackhole_kerr_spin_from_isco_efficiency_u") result(st)
      import
      type(c_measured), value :: efficiency
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_spin_from_isco_efficiency_u
    function c_kerr_spin_from_isco_efficiency_propagate(values, std_devs, correlation, gradient, &
      out, &
      detail) bind(c, name="rm_blackhole_kerr_spin_from_isco_efficiency_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_spin_from_isco_efficiency_propagate
    function c_kerr_vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_vertical_epicyclic_frequency_hz") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_vertical_epicyclic_frequency_hz
    function c_kerr_vertical_epicyclic_frequency_hz_with(settings, mass_msun, spin, radius_rg, &
      out, &
      detail) bind(c, name="rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: spin
      real(c_double), value :: radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_vertical_epicyclic_frequency_hz_with
    function c_kerr_vertical_epicyclic_frequency_hz_u(settings, mass_msun, spin, radius_rg, out, &
      detail) bind(c, name="rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: spin
      type(c_measured), value :: radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_vertical_epicyclic_frequency_hz_u
    function c_kerr_vertical_epicyclic_frequency_hz_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_kerr_vertical_epicyclic_frequency_hz_propagate
    function c_accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, &
      adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_accretion_rate_msun_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: adiabatic_index
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_accretion_rate_msun_yr
    function c_accretion_bondi_accretion_rate_msun_yr_with(settings, mass_msun, density, &
      sound_speed, adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: adiabatic_index
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_accretion_rate_msun_yr_with
    function c_accretion_bondi_accretion_rate_msun_yr_u(settings, mass_msun, density, sound_speed, &
      adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: density
      type(c_measured), value :: sound_speed
      type(c_measured), value :: adiabatic_index
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_accretion_rate_msun_yr_u
    function c_accretion_bondi_accretion_rate_msun_yr_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_accretion_rate_msun_yr_propagate
    function c_accretion_bondi_eigenvalue(adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_eigenvalue") result(st)
      import
      real(c_double), value :: adiabatic_index
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_eigenvalue
    function c_accretion_bondi_eigenvalue_u(adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_eigenvalue_u") result(st)
      import
      type(c_measured), value :: adiabatic_index
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_eigenvalue_u
    function c_accretion_bondi_eigenvalue_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_eigenvalue_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_eigenvalue_propagate
    function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, &
      relative_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: relative_speed
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr
    function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(settings, mass_msun, density, &
      sound_speed, relative_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: relative_speed
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with
    function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(settings, mass_msun, density, &
      sound_speed, relative_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: density
      type(c_measured), value :: sound_speed
      type(c_measured), value :: relative_speed
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u
    function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate
    function c_accretion_bondi_radius(mass_msun, sound_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_radius") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: sound_speed
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_radius
    function c_accretion_bondi_radius_with(settings, mass_msun, sound_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_radius_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: sound_speed
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_radius_with
    function c_accretion_bondi_radius_u(settings, mass_msun, sound_speed, out, &
      detail) bind(c, name="rm_blackhole_accretion_bondi_radius_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: sound_speed
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_radius_u
    function c_accretion_bondi_radius_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_accretion_bondi_radius_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_bondi_radius_propagate
    function c_accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, &
      out, detail) bind(c, name="rm_blackhole_accretion_disc_viscous_time_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: radius_rg
      real(c_double), value :: viscosity_alpha
      real(c_double), value :: aspect_ratio
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_disc_viscous_time_yr
    function c_accretion_disc_viscous_time_yr_with(settings, mass_msun, radius_rg, &
      viscosity_alpha, aspect_ratio, out, &
      detail) bind(c, name="rm_blackhole_accretion_disc_viscous_time_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: radius_rg
      real(c_double), value :: viscosity_alpha
      real(c_double), value :: aspect_ratio
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_disc_viscous_time_yr_with
    function c_accretion_disc_viscous_time_yr_u(settings, mass_msun, radius_rg, viscosity_alpha, &
      aspect_ratio, out, &
      detail) bind(c, name="rm_blackhole_accretion_disc_viscous_time_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: radius_rg
      type(c_measured), value :: viscosity_alpha
      type(c_measured), value :: aspect_ratio
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_disc_viscous_time_yr_u
    function c_accretion_disc_viscous_time_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_disc_viscous_time_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_disc_viscous_time_yr_propagate
    function c_accretion_eddington_accretion_rate_msun_yr(mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_accretion_rate_msun_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_accretion_rate_msun_yr
    function c_accretion_eddington_accretion_rate_msun_yr_with(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_accretion_rate_msun_yr_with
    function c_accretion_eddington_accretion_rate_msun_yr_u(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_accretion_rate_msun_yr_u
    function c_accretion_eddington_accretion_rate_msun_yr_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_accretion_rate_msun_yr_propagate
    function c_accretion_eddington_luminosity_erg_s(mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_luminosity_erg_s") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_luminosity_erg_s
    function c_accretion_eddington_luminosity_erg_s_with(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_luminosity_erg_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_luminosity_erg_s_with
    function c_accretion_eddington_luminosity_erg_s_u(settings, mass_msun, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_luminosity_erg_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_luminosity_erg_s_u
    function c_accretion_eddington_luminosity_erg_s_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_eddington_luminosity_erg_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_eddington_luminosity_erg_s_propagate
    function c_accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_flux") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), value :: radius_rg
      real(c_double), value :: inner_radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_flux
    function c_accretion_thin_disc_flux_with(settings, mass_msun, accretion_rate_msun_yr, &
      radius_rg, inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_flux_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), value :: radius_rg
      real(c_double), value :: inner_radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_flux_with
    function c_accretion_thin_disc_flux_u(settings, mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_flux_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: accretion_rate_msun_yr
      type(c_measured), value :: radius_rg
      type(c_measured), value :: inner_radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_flux_u
    function c_accretion_thin_disc_flux_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_flux_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_flux_propagate
    function c_accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_temperature") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), value :: radius_rg
      real(c_double), value :: inner_radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_temperature
    function c_accretion_thin_disc_temperature_with(settings, mass_msun, accretion_rate_msun_yr, &
      radius_rg, inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_temperature_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), value :: radius_rg
      real(c_double), value :: inner_radius_rg
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_temperature_with
    function c_accretion_thin_disc_temperature_u(settings, mass_msun, accretion_rate_msun_yr, &
      radius_rg, inner_radius_rg, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_temperature_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: accretion_rate_msun_yr
      type(c_measured), value :: radius_rg
      type(c_measured), value :: inner_radius_rg
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_temperature_u
    function c_accretion_thin_disc_temperature_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_accretion_thin_disc_temperature_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_thin_disc_temperature_propagate
    function c_accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density, out, &
      detail) bind(c, name="rm_blackhole_accretion_toomre_q_gas") result(st)
      import
      real(c_double), value :: sound_speed
      real(c_double), value :: epicyclic_frequency
      real(c_double), value :: surface_density
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_toomre_q_gas
    function c_accretion_toomre_q_gas_with(settings, sound_speed, epicyclic_frequency, &
      surface_density, out, &
      detail) bind(c, name="rm_blackhole_accretion_toomre_q_gas_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: sound_speed
      real(c_double), value :: epicyclic_frequency
      real(c_double), value :: surface_density
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_toomre_q_gas_with
    function c_accretion_toomre_q_gas_u(settings, sound_speed, epicyclic_frequency, &
      surface_density, out, &
      detail) bind(c, name="rm_blackhole_accretion_toomre_q_gas_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: sound_speed
      type(c_measured), value :: epicyclic_frequency
      type(c_measured), value :: surface_density
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_toomre_q_gas_u
    function c_accretion_toomre_q_gas_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_accretion_toomre_q_gas_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_accretion_toomre_q_gas_propagate
    function c_winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_outflow_speed_km_s") result(st)
      import
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: eddington_ratio
      real(c_double), value :: gas_fraction_ratio
      real(c_double), value :: adiabatic_index
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_outflow_speed_km_s
    function c_winds_energy_driven_outflow_speed_km_s_with(settings, velocity_dispersion_km_s, &
      eddington_ratio, gas_fraction_ratio, adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_outflow_speed_km_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: eddington_ratio
      real(c_double), value :: gas_fraction_ratio
      real(c_double), value :: adiabatic_index
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_outflow_speed_km_s_with
    function c_winds_energy_driven_outflow_speed_km_s_u(settings, velocity_dispersion_km_s, &
      eddington_ratio, gas_fraction_ratio, adiabatic_index, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_outflow_speed_km_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: velocity_dispersion_km_s
      type(c_measured), value :: eddington_ratio
      type(c_measured), value :: gas_fraction_ratio
      type(c_measured), value :: adiabatic_index
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_outflow_speed_km_s_u
    function c_winds_energy_driven_outflow_speed_km_s_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_outflow_speed_km_s_propagate
    function c_winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_shell_speed_km_s") result(st)
      import
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: eddington_ratio
      real(c_double), value :: gas_fraction_ratio
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_shell_speed_km_s
    function c_winds_energy_driven_shell_speed_km_s_with(settings, velocity_dispersion_km_s, &
      eddington_ratio, gas_fraction_ratio, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_shell_speed_km_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: eddington_ratio
      real(c_double), value :: gas_fraction_ratio
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_shell_speed_km_s_with
    function c_winds_energy_driven_shell_speed_km_s_u(settings, velocity_dispersion_km_s, &
      eddington_ratio, gas_fraction_ratio, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_shell_speed_km_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: velocity_dispersion_km_s
      type(c_measured), value :: eddington_ratio
      type(c_measured), value :: gas_fraction_ratio
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_shell_speed_km_s_u
    function c_winds_energy_driven_shell_speed_km_s_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_energy_driven_shell_speed_km_s_propagate
    function c_winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction, &
      out, &
      detail) bind(c, name="rm_blackhole_winds_momentum_driven_critical_mass_msun") result(st)
      import
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: gas_fraction
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_momentum_driven_critical_mass_msun
    function c_winds_momentum_driven_critical_mass_msun_with(settings, velocity_dispersion_km_s, &
      gas_fraction, out, &
      detail) bind(c, name="rm_blackhole_winds_momentum_driven_critical_mass_msun_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: gas_fraction
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_momentum_driven_critical_mass_msun_with
    function c_winds_momentum_driven_critical_mass_msun_u(settings, velocity_dispersion_km_s, &
      gas_fraction, out, &
      detail) bind(c, name="rm_blackhole_winds_momentum_driven_critical_mass_msun_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: velocity_dispersion_km_s
      type(c_measured), value :: gas_fraction
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_momentum_driven_critical_mass_msun_u
    function c_winds_momentum_driven_critical_mass_msun_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_winds_momentum_driven_critical_mass_msun_propagate
    function c_subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_black_hole_growth_rate_msun_yr") result(st)
      import
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_black_hole_growth_rate_msun_yr
    function c_subgrid_black_hole_growth_rate_msun_yr_with(settings, accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_black_hole_growth_rate_msun_yr_with
    function c_subgrid_black_hole_growth_rate_msun_yr_u(settings, accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: accretion_rate_msun_yr
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_black_hole_growth_rate_msun_yr_u
    function c_subgrid_black_hole_growth_rate_msun_yr_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_black_hole_growth_rate_msun_yr_propagate
    function c_subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, &
      boost_factor, out, &
      detail) bind(c, name="rm_blackhole_subgrid_capped_bondi_rate_msun_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: relative_speed
      real(c_double), value :: boost_factor
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_capped_bondi_rate_msun_yr
    function c_subgrid_capped_bondi_rate_msun_yr_with(settings, mass_msun, density, sound_speed, &
      relative_speed, boost_factor, out, &
      detail) bind(c, name="rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: density
      real(c_double), value :: sound_speed
      real(c_double), value :: relative_speed
      real(c_double), value :: boost_factor
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_capped_bondi_rate_msun_yr_with
    function c_subgrid_capped_bondi_rate_msun_yr_u(settings, mass_msun, density, sound_speed, &
      relative_speed, boost_factor, out, &
      detail) bind(c, name="rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: density
      type(c_measured), value :: sound_speed
      type(c_measured), value :: relative_speed
      type(c_measured), value :: boost_factor
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_capped_bondi_rate_msun_yr_u
    function c_subgrid_capped_bondi_rate_msun_yr_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_capped_bondi_rate_msun_yr_propagate
    function c_subgrid_density_boost_factor(hydrogen_density_cm3, out, &
      detail) bind(c, name="rm_blackhole_subgrid_density_boost_factor") result(st)
      import
      real(c_double), value :: hydrogen_density_cm3
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_density_boost_factor
    function c_subgrid_density_boost_factor_with(settings, hydrogen_density_cm3, out, &
      detail) bind(c, name="rm_blackhole_subgrid_density_boost_factor_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: hydrogen_density_cm3
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_density_boost_factor_with
    function c_subgrid_density_boost_factor_u(settings, hydrogen_density_cm3, out, &
      detail) bind(c, name="rm_blackhole_subgrid_density_boost_factor_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: hydrogen_density_cm3
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_density_boost_factor_u
    function c_subgrid_density_boost_factor_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_subgrid_density_boost_factor_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_density_boost_factor_propagate
    function c_subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, &
      viscosity_parameter, out, &
      detail) bind(c, name="rm_blackhole_subgrid_rotation_limited_accretion_factor") result(st)
      import
      real(c_double), value :: sound_speed
      real(c_double), value :: rotation_speed
      real(c_double), value :: viscosity_parameter
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_rotation_limited_accretion_factor
    function c_subgrid_rotation_limited_accretion_factor_u(sound_speed, rotation_speed, &
      viscosity_parameter, out, &
      detail) bind(c, name="rm_blackhole_subgrid_rotation_limited_accretion_factor_u") result(st)
      import
      type(c_measured), value :: sound_speed
      type(c_measured), value :: rotation_speed
      type(c_measured), value :: viscosity_parameter
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_rotation_limited_accretion_factor_u
    function c_subgrid_rotation_limited_accretion_factor_propagate(values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_rotation_limited_accretion_factor_propagate
    function c_subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_thermal_feedback_power_erg_s") result(st)
      import
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_thermal_feedback_power_erg_s
    function c_subgrid_thermal_feedback_power_erg_s_with(settings, accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_thermal_feedback_power_erg_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: accretion_rate_msun_yr
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_thermal_feedback_power_erg_s_with
    function c_subgrid_thermal_feedback_power_erg_s_u(settings, accretion_rate_msun_yr, out, &
      detail) bind(c, name="rm_blackhole_subgrid_thermal_feedback_power_erg_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: accretion_rate_msun_yr
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_thermal_feedback_power_erg_s_u
    function c_subgrid_thermal_feedback_power_erg_s_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_subgrid_thermal_feedback_power_erg_s_propagate
    function c_tde_debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_debris_energy_spread") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_debris_energy_spread
    function c_tde_debris_energy_spread_with(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_debris_energy_spread_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_debris_energy_spread_with
    function c_tde_debris_energy_spread_u(settings, mass_msun, star_mass_msun, star_radius_rsun, &
      out, detail) bind(c, name="rm_blackhole_tde_debris_energy_spread_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_debris_energy_spread_u
    function c_tde_debris_energy_spread_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_debris_energy_spread_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_debris_energy_spread_propagate
    function c_tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun, &
      out, detail) bind(c, name="rm_blackhole_tde_fallback_rate_msun_yr") result(st)
      import
      real(c_double), value :: time_yr
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_rate_msun_yr
    function c_tde_fallback_rate_msun_yr_with(settings, time_yr, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_fallback_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: time_yr
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_rate_msun_yr_with
    function c_tde_fallback_rate_msun_yr_u(settings, time_yr, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_fallback_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: time_yr
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_rate_msun_yr_u
    function c_tde_fallback_rate_msun_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_fallback_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_rate_msun_yr_propagate
    function c_tde_fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_fallback_time_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_time_yr
    function c_tde_fallback_time_yr_with(settings, mass_msun, star_mass_msun, star_radius_rsun, &
      out, detail) bind(c, name="rm_blackhole_tde_fallback_time_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_time_yr_with
    function c_tde_fallback_time_yr_u(settings, mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_fallback_time_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_time_yr_u
    function c_tde_fallback_time_yr_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_tde_fallback_time_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_fallback_time_yr_propagate
    function c_tde_hills_mass_msun(star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_hills_mass_msun") result(st)
      import
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_hills_mass_msun
    function c_tde_hills_mass_msun_with(settings, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_hills_mass_msun_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_hills_mass_msun_with
    function c_tde_hills_mass_msun_u(settings, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_hills_mass_msun_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_hills_mass_msun_u
    function c_tde_hills_mass_msun_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_tde_hills_mass_msun_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_hills_mass_msun_propagate
    function c_tde_peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_eddington_ratio") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_eddington_ratio
    function c_tde_peak_fallback_eddington_ratio_with(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_eddington_ratio_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_eddington_ratio_with
    function c_tde_peak_fallback_eddington_ratio_u(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_eddington_ratio_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_eddington_ratio_u
    function c_tde_peak_fallback_eddington_ratio_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_eddington_ratio_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_eddington_ratio_propagate
    function c_tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_rate_msun_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_rate_msun_yr
    function c_tde_peak_fallback_rate_msun_yr_with(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_rate_msun_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_rate_msun_yr_with
    function c_tde_peak_fallback_rate_msun_yr_u(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_rate_msun_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_rate_msun_yr_u
    function c_tde_peak_fallback_rate_msun_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_peak_fallback_rate_msun_yr_propagate
    function c_tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, out, &
      detail) bind(c, name="rm_blackhole_tde_penetration_factor") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), value :: pericentre_radius
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_penetration_factor
    function c_tde_penetration_factor_with(settings, mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, out, &
      detail) bind(c, name="rm_blackhole_tde_penetration_factor_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), value :: pericentre_radius
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_penetration_factor_with
    function c_tde_penetration_factor_u(settings, mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, out, &
      detail) bind(c, name="rm_blackhole_tde_penetration_factor_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_measured), value :: pericentre_radius
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_penetration_factor_u
    function c_tde_penetration_factor_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_tde_penetration_factor_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_penetration_factor_propagate
    function c_tde_super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_super_eddington_end_time_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_super_eddington_end_time_yr
    function c_tde_super_eddington_end_time_yr_with(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_super_eddington_end_time_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_super_eddington_end_time_yr_with
    function c_tde_super_eddington_end_time_yr_u(settings, mass_msun, star_mass_msun, &
      star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_super_eddington_end_time_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_super_eddington_end_time_yr_u
    function c_tde_super_eddington_end_time_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_super_eddington_end_time_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_super_eddington_end_time_yr_propagate
    function c_tde_tidal_radius(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius
    function c_tde_tidal_radius_with(settings, mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_with
    function c_tde_tidal_radius_u(settings, mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_u
    function c_tde_tidal_radius_propagate(settings, values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_propagate
    function c_tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius_rg") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_rg
    function c_tde_tidal_radius_rg_with(settings, mass_msun, star_mass_msun, star_radius_rsun, &
      out, detail) bind(c, name="rm_blackhole_tde_tidal_radius_rg_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: star_mass_msun
      real(c_double), value :: star_radius_rsun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_rg_with
    function c_tde_tidal_radius_rg_u(settings, mass_msun, star_mass_msun, star_radius_rsun, out, &
      detail) bind(c, name="rm_blackhole_tde_tidal_radius_rg_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: star_mass_msun
      type(c_measured), value :: star_radius_rsun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_rg_u
    function c_tde_tidal_radius_rg_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_tde_tidal_radius_rg_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_tde_tidal_radius_rg_propagate
    function c_binary_chirp_mass_msun(mass1_msun, mass2_msun, out, &
      detail) bind(c, name="rm_blackhole_binary_chirp_mass_msun") result(st)
      import
      real(c_double), value :: mass1_msun
      real(c_double), value :: mass2_msun
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_chirp_mass_msun
    function c_binary_chirp_mass_msun_u(mass1_msun, mass2_msun, out, &
      detail) bind(c, name="rm_blackhole_binary_chirp_mass_msun_u") result(st)
      import
      type(c_measured), value :: mass1_msun
      type(c_measured), value :: mass2_msun
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_chirp_mass_msun_u
    function c_binary_chirp_mass_msun_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_binary_chirp_mass_msun_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_chirp_mass_msun_propagate
    function c_binary_eccentricity_enhancement(eccentricity, out, &
      detail) bind(c, name="rm_blackhole_binary_eccentricity_enhancement") result(st)
      import
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_eccentricity_enhancement
    function c_binary_eccentricity_enhancement_u(eccentricity, out, &
      detail) bind(c, name="rm_blackhole_binary_eccentricity_enhancement_u") result(st)
      import
      type(c_measured), value :: eccentricity
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_eccentricity_enhancement_u
    function c_binary_eccentricity_enhancement_propagate(values, std_devs, correlation, gradient, &
      out, &
      detail) bind(c, name="rm_blackhole_binary_eccentricity_enhancement_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_eccentricity_enhancement_propagate
    function c_binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &
      out, detail) bind(c, name="rm_blackhole_binary_merger_time_yr") result(st)
      import
      real(c_double), value :: mass1_msun
      real(c_double), value :: mass2_msun
      real(c_double), value :: semi_major_axis_pc
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_merger_time_yr
    function c_binary_merger_time_yr_with(settings, mass1_msun, mass2_msun, semi_major_axis_pc, &
      eccentricity, out, &
      detail) bind(c, name="rm_blackhole_binary_merger_time_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass1_msun
      real(c_double), value :: mass2_msun
      real(c_double), value :: semi_major_axis_pc
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_merger_time_yr_with
    function c_binary_merger_time_yr_u(settings, mass1_msun, mass2_msun, semi_major_axis_pc, &
      eccentricity, out, detail) bind(c, name="rm_blackhole_binary_merger_time_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass1_msun
      type(c_measured), value :: mass2_msun
      type(c_measured), value :: semi_major_axis_pc
      type(c_measured), value :: eccentricity
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_merger_time_yr_u
    function c_binary_merger_time_yr_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_binary_merger_time_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_merger_time_yr_propagate
    function c_binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, &
      velocity_dispersion_km_s, hardening_rate, out, &
      detail) bind(c, name="rm_blackhole_binary_stellar_hardening_time_yr") result(st)
      import
      real(c_double), value :: semi_major_axis_pc
      real(c_double), value :: stellar_density_msun_pc3
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: hardening_rate
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_stellar_hardening_time_yr
    function c_binary_stellar_hardening_time_yr_with(settings, semi_major_axis_pc, &
      stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, out, &
      detail) bind(c, name="rm_blackhole_binary_stellar_hardening_time_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: semi_major_axis_pc
      real(c_double), value :: stellar_density_msun_pc3
      real(c_double), value :: velocity_dispersion_km_s
      real(c_double), value :: hardening_rate
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_stellar_hardening_time_yr_with
    function c_binary_stellar_hardening_time_yr_u(settings, semi_major_axis_pc, &
      stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, out, &
      detail) bind(c, name="rm_blackhole_binary_stellar_hardening_time_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: semi_major_axis_pc
      type(c_measured), value :: stellar_density_msun_pc3
      type(c_measured), value :: velocity_dispersion_km_s
      type(c_measured), value :: hardening_rate
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_stellar_hardening_time_yr_u
    function c_binary_stellar_hardening_time_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_binary_stellar_hardening_time_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_binary_stellar_hardening_time_yr_propagate
    function c_gw_background_characteristic_strain(frequency_hz, amplitude, &
      reference_frequency_hz, spectral_exponent, out, &
      detail) bind(c, name="rm_blackhole_gw_background_characteristic_strain") result(st)
      import
      real(c_double), value :: frequency_hz
      real(c_double), value :: amplitude
      real(c_double), value :: reference_frequency_hz
      real(c_double), value :: spectral_exponent
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_background_characteristic_strain
    function c_gw_background_characteristic_strain_u(frequency_hz, amplitude, &
      reference_frequency_hz, spectral_exponent, out, &
      detail) bind(c, name="rm_blackhole_gw_background_characteristic_strain_u") result(st)
      import
      type(c_measured), value :: frequency_hz
      type(c_measured), value :: amplitude
      type(c_measured), value :: reference_frequency_hz
      type(c_measured), value :: spectral_exponent
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_background_characteristic_strain_u
    function c_gw_background_characteristic_strain_propagate(values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_gw_background_characteristic_strain_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_background_characteristic_strain_propagate
    function c_gw_gw_frequency_hz(orbital_period_yr, redshift, out, &
      detail) bind(c, name="rm_blackhole_gw_gw_frequency_hz") result(st)
      import
      real(c_double), value :: orbital_period_yr
      real(c_double), value :: redshift
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_gw_frequency_hz
    function c_gw_gw_frequency_hz_with(settings, orbital_period_yr, redshift, out, &
      detail) bind(c, name="rm_blackhole_gw_gw_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: orbital_period_yr
      real(c_double), value :: redshift
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_gw_frequency_hz_with
    function c_gw_gw_frequency_hz_u(settings, orbital_period_yr, redshift, out, &
      detail) bind(c, name="rm_blackhole_gw_gw_frequency_hz_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: orbital_period_yr
      type(c_measured), value :: redshift
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_gw_frequency_hz_u
    function c_gw_gw_frequency_hz_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_gw_gw_frequency_hz_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_gw_frequency_hz_propagate
    function c_gw_hellings_downs(separation_rad, out, &
      detail) bind(c, name="rm_blackhole_gw_hellings_downs") result(st)
      import
      real(c_double), value :: separation_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_hellings_downs
    function c_gw_hellings_downs_u(separation_rad, out, &
      detail) bind(c, name="rm_blackhole_gw_hellings_downs_u") result(st)
      import
      type(c_measured), value :: separation_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_hellings_downs_u
    function c_gw_hellings_downs_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_gw_hellings_downs_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_hellings_downs_propagate
    function c_gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc, out, &
      detail) bind(c, name="rm_blackhole_gw_strain_amplitude_face_on") result(st)
      import
      real(c_double), value :: chirp_mass_msun
      real(c_double), value :: gw_frequency_hz
      real(c_double), value :: distance_mpc
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_strain_amplitude_face_on
    function c_gw_strain_amplitude_face_on_with(settings, chirp_mass_msun, gw_frequency_hz, &
      distance_mpc, out, &
      detail) bind(c, name="rm_blackhole_gw_strain_amplitude_face_on_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: chirp_mass_msun
      real(c_double), value :: gw_frequency_hz
      real(c_double), value :: distance_mpc
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_strain_amplitude_face_on_with
    function c_gw_strain_amplitude_face_on_u(settings, chirp_mass_msun, gw_frequency_hz, &
      distance_mpc, out, &
      detail) bind(c, name="rm_blackhole_gw_strain_amplitude_face_on_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: chirp_mass_msun
      type(c_measured), value :: gw_frequency_hz
      type(c_measured), value :: distance_mpc
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_strain_amplitude_face_on_u
    function c_gw_strain_amplitude_face_on_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_gw_strain_amplitude_face_on_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_gw_strain_amplitude_face_on_propagate
    function c_remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_mass_fraction") result(st)
      import
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1_parallel
      real(c_double), value :: spin2_parallel
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_mass_fraction
    function c_remnant_final_mass_fraction_with(settings, mass_ratio, spin1_parallel, &
      spin2_parallel, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_mass_fraction_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1_parallel
      real(c_double), value :: spin2_parallel
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_mass_fraction_with
    function c_remnant_final_mass_fraction_u(settings, mass_ratio, spin1_parallel, spin2_parallel, &
      out, detail) bind(c, name="rm_blackhole_remnant_final_mass_fraction_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_ratio
      type(c_measured), value :: spin1_parallel
      type(c_measured), value :: spin2_parallel
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_mass_fraction_u
    function c_remnant_final_mass_fraction_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_mass_fraction_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_mass_fraction_propagate
    function c_remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, &
      out, detail) bind(c, name="rm_blackhole_remnant_final_spin") result(st)
      import
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1
      real(c_double), value :: spin2
      real(c_double), value :: tilt1_rad
      real(c_double), value :: tilt2_rad
      real(c_double), value :: delta_phi_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin
    function c_remnant_final_spin_with(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, out, detail) bind(c, name="rm_blackhole_remnant_final_spin_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1
      real(c_double), value :: spin2
      real(c_double), value :: tilt1_rad
      real(c_double), value :: tilt2_rad
      real(c_double), value :: delta_phi_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_with
    function c_remnant_final_spin_u(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, out, detail) bind(c, name="rm_blackhole_remnant_final_spin_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_ratio
      type(c_measured), value :: spin1
      type(c_measured), value :: spin2
      type(c_measured), value :: tilt1_rad
      type(c_measured), value :: tilt2_rad
      type(c_measured), value :: delta_phi_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_u
    function c_remnant_final_spin_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_remnant_final_spin_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_propagate
    function c_remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_spin_aligned") result(st)
      import
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1_parallel
      real(c_double), value :: spin2_parallel
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_aligned
    function c_remnant_final_spin_aligned_with(settings, mass_ratio, spin1_parallel, &
      spin2_parallel, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_spin_aligned_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1_parallel
      real(c_double), value :: spin2_parallel
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_aligned_with
    function c_remnant_final_spin_aligned_u(settings, mass_ratio, spin1_parallel, spin2_parallel, &
      out, detail) bind(c, name="rm_blackhole_remnant_final_spin_aligned_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_ratio
      type(c_measured), value :: spin1_parallel
      type(c_measured), value :: spin2_parallel
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_aligned_u
    function c_remnant_final_spin_aligned_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_remnant_final_spin_aligned_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_final_spin_aligned_propagate
    function c_remnant_qnm_frequency_hz(mode_key, mode_key_len, mass_final_msun, spin_final, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_frequency_hz") result(st)
      import
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      real(c_double), value :: mass_final_msun
      real(c_double), value :: spin_final
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_frequency_hz
    function c_remnant_qnm_frequency_hz_with(settings, mode_key, mode_key_len, mass_final_msun, &
      spin_final, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      real(c_double), value :: mass_final_msun
      real(c_double), value :: spin_final
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_frequency_hz_with
    function c_remnant_qnm_frequency_hz_u(settings, mode_key, mode_key_len, mass_final_msun, &
      spin_final, out, detail) bind(c, name="rm_blackhole_remnant_qnm_frequency_hz_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      type(c_measured), value :: mass_final_msun
      type(c_measured), value :: spin_final
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_frequency_hz_u
    function c_remnant_qnm_frequency_hz_propagate(settings, mode_key, mode_key_len, values, &
      std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_frequency_hz_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_frequency_hz_propagate
    function c_remnant_qnm_quality_factor(mode_key, mode_key_len, spin_final, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_quality_factor") result(st)
      import
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      real(c_double), value :: spin_final
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_quality_factor
    function c_remnant_qnm_quality_factor_u(mode_key, mode_key_len, spin_final, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_quality_factor_u") result(st)
      import
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      type(c_measured), value :: spin_final
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_quality_factor_u
    function c_remnant_qnm_quality_factor_propagate(mode_key, mode_key_len, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_remnant_qnm_quality_factor_propagate") result(st)
      import
      character(kind=c_char), intent(in) :: mode_key(*)
      integer(c_size_t), value :: mode_key_len
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_qnm_quality_factor_propagate
    function c_remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, phase_rad, out, &
      detail) bind(c, name="rm_blackhole_remnant_recoil_speed_km_s") result(st)
      import
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1
      real(c_double), value :: spin2
      real(c_double), value :: tilt1_rad
      real(c_double), value :: tilt2_rad
      real(c_double), value :: delta_phi_rad
      real(c_double), value :: phase_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_recoil_speed_km_s
    function c_remnant_recoil_speed_km_s_with(settings, mass_ratio, spin1, spin2, tilt1_rad, &
      tilt2_rad, delta_phi_rad, phase_rad, out, &
      detail) bind(c, name="rm_blackhole_remnant_recoil_speed_km_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_ratio
      real(c_double), value :: spin1
      real(c_double), value :: spin2
      real(c_double), value :: tilt1_rad
      real(c_double), value :: tilt2_rad
      real(c_double), value :: delta_phi_rad
      real(c_double), value :: phase_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_recoil_speed_km_s_with
    function c_remnant_recoil_speed_km_s_u(settings, mass_ratio, spin1, spin2, tilt1_rad, &
      tilt2_rad, delta_phi_rad, phase_rad, out, &
      detail) bind(c, name="rm_blackhole_remnant_recoil_speed_km_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_ratio
      type(c_measured), value :: spin1
      type(c_measured), value :: spin2
      type(c_measured), value :: tilt1_rad
      type(c_measured), value :: tilt2_rad
      type(c_measured), value :: delta_phi_rad
      type(c_measured), value :: phase_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_recoil_speed_km_s_u
    function c_remnant_recoil_speed_km_s_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_remnant_recoil_speed_km_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_remnant_recoil_speed_km_s_propagate
    function c_orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_eccentric_anomaly_rad") result(st)
      import
      real(c_double), value :: mean_anomaly_rad
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_eccentric_anomaly_rad
    function c_orbit_eccentric_anomaly_rad_u(mean_anomaly_rad, eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_eccentric_anomaly_rad_u") result(st)
      import
      type(c_measured), value :: mean_anomaly_rad
      type(c_measured), value :: eccentricity
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_eccentric_anomaly_rad_u
    function c_orbit_eccentric_anomaly_rad_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_eccentric_anomaly_rad_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_eccentric_anomaly_rad_propagate
    function c_orbit_orbital_period_yr(mass_msun, semi_major_axis_au, out, &
      detail) bind(c, name="rm_blackhole_orbit_orbital_period_yr") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_orbital_period_yr
    function c_orbit_orbital_period_yr_with(settings, mass_msun, semi_major_axis_au, out, &
      detail) bind(c, name="rm_blackhole_orbit_orbital_period_yr_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_orbital_period_yr_with
    function c_orbit_orbital_period_yr_u(settings, mass_msun, semi_major_axis_au, out, &
      detail) bind(c, name="rm_blackhole_orbit_orbital_period_yr_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: semi_major_axis_au
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_orbital_period_yr_u
    function c_orbit_orbital_period_yr_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_orbital_period_yr_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_orbital_period_yr_propagate
    function c_orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_radial_velocity_km_s") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_radial_velocity_km_s
    function c_orbit_radial_velocity_km_s_with(settings, mass_msun, semi_major_axis_au, &
      eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_radial_velocity_km_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_radial_velocity_km_s_with
    function c_orbit_radial_velocity_km_s_u(settings, mass_msun, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_radial_velocity_km_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: semi_major_axis_au
      type(c_measured), value :: eccentricity
      type(c_measured), value :: inclination_rad
      type(c_measured), value :: pericentre_rad
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_radial_velocity_km_s_u
    function c_orbit_radial_velocity_km_s_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_radial_velocity_km_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_radial_velocity_km_s_propagate
    function c_orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, &
      eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_relativistic_redshift") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_relativistic_redshift
    function c_orbit_relativistic_redshift_with(settings, mass_msun, semi_major_axis_au, &
      eccentricity, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_relativistic_redshift_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_relativistic_redshift_with
    function c_orbit_relativistic_redshift_u(settings, mass_msun, semi_major_axis_au, &
      eccentricity, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_relativistic_redshift_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: semi_major_axis_au
      type(c_measured), value :: eccentricity
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_relativistic_redshift_u
    function c_orbit_relativistic_redshift_propagate(settings, values, std_devs, correlation, &
      gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_relativistic_redshift_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_relativistic_redshift_propagate
    function c_orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_roemer_delay_s") result(st)
      import
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_roemer_delay_s
    function c_orbit_roemer_delay_s_with(settings, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_roemer_delay_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_roemer_delay_s_with
    function c_orbit_roemer_delay_s_u(settings, semi_major_axis_au, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_roemer_delay_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: semi_major_axis_au
      type(c_measured), value :: eccentricity
      type(c_measured), value :: inclination_rad
      type(c_measured), value :: pericentre_rad
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_roemer_delay_s_u
    function c_orbit_roemer_delay_s_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_orbit_roemer_delay_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_roemer_delay_s_propagate
    function c_orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity, &
      out, detail) bind(c, name="rm_blackhole_orbit_schwarzschild_precession_rad") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_schwarzschild_precession_rad
    function c_orbit_schwarzschild_precession_rad_with(settings, mass_msun, semi_major_axis_au, &
      eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_schwarzschild_precession_rad_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: semi_major_axis_au
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_schwarzschild_precession_rad_with
    function c_orbit_schwarzschild_precession_rad_u(settings, mass_msun, semi_major_axis_au, &
      eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_schwarzschild_precession_rad_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: semi_major_axis_au
      type(c_measured), value :: eccentricity
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_schwarzschild_precession_rad_u
    function c_orbit_schwarzschild_precession_rad_propagate(settings, values, std_devs, &
      correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_schwarzschild_precession_rad_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_schwarzschild_precession_rad_propagate
    function c_orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, &
      eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_shapiro_delay_s") result(st)
      import
      real(c_double), value :: mass_msun
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_shapiro_delay_s
    function c_orbit_shapiro_delay_s_with(settings, mass_msun, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_shapiro_delay_s_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), value :: mass_msun
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_shapiro_delay_s_with
    function c_orbit_shapiro_delay_s_u(settings, mass_msun, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_shapiro_delay_s_u") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      type(c_measured), value :: mass_msun
      type(c_measured), value :: eccentricity
      type(c_measured), value :: inclination_rad
      type(c_measured), value :: pericentre_rad
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_shapiro_delay_s_u
    function c_orbit_shapiro_delay_s_propagate(settings, values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_orbit_shapiro_delay_s_propagate") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_shapiro_delay_s_propagate
    function c_orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_sky_offset_east_arcsec") result(st)
      import
      real(c_double), value :: semi_major_axis_arcsec
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: node_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_east_arcsec
    function c_orbit_sky_offset_east_arcsec_u(semi_major_axis_arcsec, eccentricity, &
      inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_sky_offset_east_arcsec_u") result(st)
      import
      type(c_measured), value :: semi_major_axis_arcsec
      type(c_measured), value :: eccentricity
      type(c_measured), value :: inclination_rad
      type(c_measured), value :: node_rad
      type(c_measured), value :: pericentre_rad
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_east_arcsec_u
    function c_orbit_sky_offset_east_arcsec_propagate(values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_orbit_sky_offset_east_arcsec_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_east_arcsec_propagate
    function c_orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, &
      inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_sky_offset_north_arcsec") result(st)
      import
      real(c_double), value :: semi_major_axis_arcsec
      real(c_double), value :: eccentricity
      real(c_double), value :: inclination_rad
      real(c_double), value :: node_rad
      real(c_double), value :: pericentre_rad
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_north_arcsec
    function c_orbit_sky_offset_north_arcsec_u(semi_major_axis_arcsec, eccentricity, &
      inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, out, &
      detail) bind(c, name="rm_blackhole_orbit_sky_offset_north_arcsec_u") result(st)
      import
      type(c_measured), value :: semi_major_axis_arcsec
      type(c_measured), value :: eccentricity
      type(c_measured), value :: inclination_rad
      type(c_measured), value :: node_rad
      type(c_measured), value :: pericentre_rad
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_north_arcsec_u
    function c_orbit_sky_offset_north_arcsec_propagate(values, std_devs, correlation, gradient, &
      out, detail) bind(c, name="rm_blackhole_orbit_sky_offset_north_arcsec_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_sky_offset_north_arcsec_propagate
    function c_orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_true_anomaly_rad") result(st)
      import
      real(c_double), value :: eccentric_anomaly_rad
      real(c_double), value :: eccentricity
      real(c_double), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_true_anomaly_rad
    function c_orbit_true_anomaly_rad_u(eccentric_anomaly_rad, eccentricity, out, &
      detail) bind(c, name="rm_blackhole_orbit_true_anomaly_rad_u") result(st)
      import
      type(c_measured), value :: eccentric_anomaly_rad
      type(c_measured), value :: eccentricity
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_true_anomaly_rad_u
    function c_orbit_true_anomaly_rad_propagate(values, std_devs, correlation, gradient, out, &
      detail) bind(c, name="rm_blackhole_orbit_true_anomaly_rad_propagate") result(st)
      import
      real(c_double), intent(in) :: values(*)
      real(c_double), intent(in) :: std_devs(*)
      type(c_ptr), value :: correlation
      real(c_double), intent(inout) :: gradient(*)
      type(c_uncertain), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_orbit_true_anomaly_rad_propagate
    function c_batch_horizon_radius_rg(spin, len, out, out_len, &
      detail) bind(c, name="rm_blackhole_batch_horizon_radius_rg") result(st)
      import
      real(c_double), intent(in) :: spin(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_horizon_radius_rg
    function c_batch_isco_radius_rg(spin, len, out, out_len, &
      detail) bind(c, name="rm_blackhole_batch_isco_radius_rg") result(st)
      import
      real(c_double), intent(in) :: spin(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_isco_radius_rg
    function c_batch_photon_orbit_radius_rg(spin, len, out, out_len, &
      detail) bind(c, name="rm_blackhole_batch_photon_orbit_radius_rg") result(st)
      import
      real(c_double), intent(in) :: spin(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_photon_orbit_radius_rg
    function c_batch_isco_efficiency(spin, len, out, out_len, &
      detail) bind(c, name="rm_blackhole_batch_isco_efficiency") result(st)
      import
      real(c_double), intent(in) :: spin(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_isco_efficiency
    function c_batch_orbital_frequency_hz_with(settings, mass_msun, spin, radius_rg, len, out, &
      out_len, detail) bind(c, name="rm_blackhole_batch_orbital_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: mass_msun(*)
      real(c_double), intent(in) :: spin(*)
      real(c_double), intent(in) :: radius_rg(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_orbital_frequency_hz_with
    function c_batch_gw_frequency_hz_with(settings, orbital_period_yr, redshift, len, out, &
      out_len, detail) bind(c, name="rm_blackhole_batch_gw_frequency_hz_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: orbital_period_yr(*)
      real(c_double), intent(in) :: redshift(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_gw_frequency_hz_with
    function c_batch_strain_amplitude_face_on_with(settings, chirp_mass_msun, gw_frequency_hz, &
      distance_mpc, len, out, out_len, &
      detail) bind(c, name="rm_blackhole_batch_strain_amplitude_face_on_with") result(st)
      import
      integer(c_int64_t), intent(in) :: settings(*)
      real(c_double), intent(in) :: chirp_mass_msun(*)
      real(c_double), intent(in) :: gw_frequency_hz(*)
      real(c_double), intent(in) :: distance_mpc(*)
      integer(c_size_t), value :: len
      real(c_double), intent(inout) :: out(*)
      integer(c_size_t), value :: out_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_batch_strain_amplitude_face_on_with
  end interface

  public :: kerr_gravitational_radius, kerr_gravitational_radius_propagate
  interface kerr_gravitational_radius
    module procedure kerr_gravitational_radius_r, &
      kerr_gravitational_radius_m
  end interface kerr_gravitational_radius
  public :: kerr_horizon_radius_rg, kerr_horizon_radius_rg_propagate
  interface kerr_horizon_radius_rg
    module procedure kerr_horizon_radius_rg_r, &
      kerr_horizon_radius_rg_m
  end interface kerr_horizon_radius_rg
  public :: kerr_isco_efficiency, kerr_isco_efficiency_propagate
  interface kerr_isco_efficiency
    module procedure kerr_isco_efficiency_r, &
      kerr_isco_efficiency_m
  end interface kerr_isco_efficiency
  public :: kerr_isco_radius_rg, kerr_isco_radius_rg_propagate
  interface kerr_isco_radius_rg
    module procedure kerr_isco_radius_rg_r, &
      kerr_isco_radius_rg_m
  end interface kerr_isco_radius_rg
  public :: kerr_orbit_specific_energy, kerr_orbit_specific_energy_propagate
  interface kerr_orbit_specific_energy
    module procedure kerr_orbit_specific_energy_r, &
      kerr_orbit_specific_energy_m
  end interface kerr_orbit_specific_energy
  public :: kerr_orbital_frequency_hz, kerr_orbital_frequency_hz_propagate
  interface kerr_orbital_frequency_hz
    module procedure kerr_orbital_frequency_hz_r, &
      kerr_orbital_frequency_hz_m
  end interface kerr_orbital_frequency_hz
  public :: kerr_photon_orbit_radius_rg, kerr_photon_orbit_radius_rg_propagate
  interface kerr_photon_orbit_radius_rg
    module procedure kerr_photon_orbit_radius_rg_r, &
      kerr_photon_orbit_radius_rg_m
  end interface kerr_photon_orbit_radius_rg
  public :: kerr_radial_epicyclic_frequency_hz, kerr_radial_epicyclic_frequency_hz_propagate
  interface kerr_radial_epicyclic_frequency_hz
    module procedure &
      kerr_radial_epicyclic_frequency_hz_r, &
      kerr_radial_epicyclic_frequency_hz_m
  end interface kerr_radial_epicyclic_frequency_hz
  public :: kerr_spin_from_isco_efficiency, kerr_spin_from_isco_efficiency_propagate
  interface kerr_spin_from_isco_efficiency
    module procedure kerr_spin_from_isco_efficiency_r, &
      kerr_spin_from_isco_efficiency_m
  end interface kerr_spin_from_isco_efficiency
  public :: kerr_vertical_epicyclic_frequency_hz, kerr_vertical_epicyclic_frequency_hz_propagate
  interface kerr_vertical_epicyclic_frequency_hz
    module procedure &
      kerr_vertical_epicyclic_frequency_hz_r, &
      kerr_vertical_epicyclic_frequency_hz_m
  end interface kerr_vertical_epicyclic_frequency_hz
  public :: accretion_bondi_accretion_rate_msun_yr, accretion_bondi_accretion_rate_msun_yr_propagate
  interface accretion_bondi_accretion_rate_msun_yr
    module procedure &
      accretion_bondi_accretion_rate_msun_yr_r, &
      accretion_bondi_accretion_rate_msun_yr_m
  end interface accretion_bondi_accretion_rate_msun_yr
  public :: accretion_bondi_eigenvalue, accretion_bondi_eigenvalue_propagate
  interface accretion_bondi_eigenvalue
    module procedure accretion_bondi_eigenvalue_r, &
      accretion_bondi_eigenvalue_m
  end interface accretion_bondi_eigenvalue
  public :: accretion_bondi_hoyle_lyttleton_rate_msun_yr, accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate
  interface accretion_bondi_hoyle_lyttleton_rate_msun_yr
    module procedure &
      accretion_bondi_hoyle_lyttleton_rate_msun_yr_r, &
      accretion_bondi_hoyle_lyttleton_rate_msun_yr_m
  end interface accretion_bondi_hoyle_lyttleton_rate_msun_yr
  public :: accretion_bondi_radius, accretion_bondi_radius_propagate
  interface accretion_bondi_radius
    module procedure accretion_bondi_radius_r, &
      accretion_bondi_radius_m
  end interface accretion_bondi_radius
  public :: accretion_disc_viscous_time_yr, accretion_disc_viscous_time_yr_propagate
  interface accretion_disc_viscous_time_yr
    module procedure accretion_disc_viscous_time_yr_r, &
      accretion_disc_viscous_time_yr_m
  end interface accretion_disc_viscous_time_yr
  public :: accretion_eddington_accretion_rate_msun_yr, accretion_eddington_accretion_rate_msun_yr_propagate
  interface accretion_eddington_accretion_rate_msun_yr
    module procedure &
      accretion_eddington_accretion_rate_msun_yr_r, &
      accretion_eddington_accretion_rate_msun_yr_m
  end interface accretion_eddington_accretion_rate_msun_yr
  public :: accretion_eddington_luminosity_erg_s, accretion_eddington_luminosity_erg_s_propagate
  interface accretion_eddington_luminosity_erg_s
    module procedure &
      accretion_eddington_luminosity_erg_s_r, &
      accretion_eddington_luminosity_erg_s_m
  end interface accretion_eddington_luminosity_erg_s
  public :: accretion_thin_disc_flux, accretion_thin_disc_flux_propagate
  interface accretion_thin_disc_flux
    module procedure accretion_thin_disc_flux_r, &
      accretion_thin_disc_flux_m
  end interface accretion_thin_disc_flux
  public :: accretion_thin_disc_temperature, accretion_thin_disc_temperature_propagate
  interface accretion_thin_disc_temperature
    module procedure &
      accretion_thin_disc_temperature_r, &
      accretion_thin_disc_temperature_m
  end interface accretion_thin_disc_temperature
  public :: accretion_toomre_q_gas, accretion_toomre_q_gas_propagate
  interface accretion_toomre_q_gas
    module procedure accretion_toomre_q_gas_r, &
      accretion_toomre_q_gas_m
  end interface accretion_toomre_q_gas
  public :: winds_energy_driven_outflow_speed_km_s, winds_energy_driven_outflow_speed_km_s_propagate
  interface winds_energy_driven_outflow_speed_km_s
    module procedure &
      winds_energy_driven_outflow_speed_km_s_r, &
      winds_energy_driven_outflow_speed_km_s_m
  end interface winds_energy_driven_outflow_speed_km_s
  public :: winds_energy_driven_shell_speed_km_s, winds_energy_driven_shell_speed_km_s_propagate
  interface winds_energy_driven_shell_speed_km_s
    module procedure &
      winds_energy_driven_shell_speed_km_s_r, &
      winds_energy_driven_shell_speed_km_s_m
  end interface winds_energy_driven_shell_speed_km_s
  public :: winds_momentum_driven_critical_mass_msun, winds_momentum_driven_critical_mass_msun_propagate
  interface winds_momentum_driven_critical_mass_msun
    module procedure &
      winds_momentum_driven_critical_mass_msun_r, &
      winds_momentum_driven_critical_mass_msun_m
  end interface winds_momentum_driven_critical_mass_msun
  public :: subgrid_black_hole_growth_rate_msun_yr, subgrid_black_hole_growth_rate_msun_yr_propagate
  interface subgrid_black_hole_growth_rate_msun_yr
    module procedure &
      subgrid_black_hole_growth_rate_msun_yr_r, &
      subgrid_black_hole_growth_rate_msun_yr_m
  end interface subgrid_black_hole_growth_rate_msun_yr
  public :: subgrid_capped_bondi_rate_msun_yr, subgrid_capped_bondi_rate_msun_yr_propagate
  interface subgrid_capped_bondi_rate_msun_yr
    module procedure &
      subgrid_capped_bondi_rate_msun_yr_r, &
      subgrid_capped_bondi_rate_msun_yr_m
  end interface subgrid_capped_bondi_rate_msun_yr
  public :: subgrid_density_boost_factor, subgrid_density_boost_factor_propagate
  interface subgrid_density_boost_factor
    module procedure subgrid_density_boost_factor_r, &
      subgrid_density_boost_factor_m
  end interface subgrid_density_boost_factor
  public :: subgrid_rotation_limited_accretion_factor, subgrid_rotation_limited_accretion_factor_propagate
  interface subgrid_rotation_limited_accretion_factor
    module procedure &
      subgrid_rotation_limited_accretion_factor_r, &
      subgrid_rotation_limited_accretion_factor_m
  end interface subgrid_rotation_limited_accretion_factor
  public :: subgrid_thermal_feedback_power_erg_s, subgrid_thermal_feedback_power_erg_s_propagate
  interface subgrid_thermal_feedback_power_erg_s
    module procedure &
      subgrid_thermal_feedback_power_erg_s_r, &
      subgrid_thermal_feedback_power_erg_s_m
  end interface subgrid_thermal_feedback_power_erg_s
  public :: tde_debris_energy_spread, tde_debris_energy_spread_propagate
  interface tde_debris_energy_spread
    module procedure tde_debris_energy_spread_r, &
      tde_debris_energy_spread_m
  end interface tde_debris_energy_spread
  public :: tde_fallback_rate_msun_yr, tde_fallback_rate_msun_yr_propagate
  interface tde_fallback_rate_msun_yr
    module procedure tde_fallback_rate_msun_yr_r, &
      tde_fallback_rate_msun_yr_m
  end interface tde_fallback_rate_msun_yr
  public :: tde_fallback_time_yr, tde_fallback_time_yr_propagate
  interface tde_fallback_time_yr
    module procedure tde_fallback_time_yr_r, &
      tde_fallback_time_yr_m
  end interface tde_fallback_time_yr
  public :: tde_hills_mass_msun, tde_hills_mass_msun_propagate
  interface tde_hills_mass_msun
    module procedure tde_hills_mass_msun_r, &
      tde_hills_mass_msun_m
  end interface tde_hills_mass_msun
  public :: tde_peak_fallback_eddington_ratio, tde_peak_fallback_eddington_ratio_propagate
  interface tde_peak_fallback_eddington_ratio
    module procedure &
      tde_peak_fallback_eddington_ratio_r, &
      tde_peak_fallback_eddington_ratio_m
  end interface tde_peak_fallback_eddington_ratio
  public :: tde_peak_fallback_rate_msun_yr, tde_peak_fallback_rate_msun_yr_propagate
  interface tde_peak_fallback_rate_msun_yr
    module procedure tde_peak_fallback_rate_msun_yr_r, &
      tde_peak_fallback_rate_msun_yr_m
  end interface tde_peak_fallback_rate_msun_yr
  public :: tde_penetration_factor, tde_penetration_factor_propagate
  interface tde_penetration_factor
    module procedure tde_penetration_factor_r, &
      tde_penetration_factor_m
  end interface tde_penetration_factor
  public :: tde_super_eddington_end_time_yr, tde_super_eddington_end_time_yr_propagate
  interface tde_super_eddington_end_time_yr
    module procedure &
      tde_super_eddington_end_time_yr_r, &
      tde_super_eddington_end_time_yr_m
  end interface tde_super_eddington_end_time_yr
  public :: tde_tidal_radius, tde_tidal_radius_propagate
  interface tde_tidal_radius
    module procedure tde_tidal_radius_r, &
      tde_tidal_radius_m
  end interface tde_tidal_radius
  public :: tde_tidal_radius_rg, tde_tidal_radius_rg_propagate
  interface tde_tidal_radius_rg
    module procedure tde_tidal_radius_rg_r, &
      tde_tidal_radius_rg_m
  end interface tde_tidal_radius_rg
  public :: binary_chirp_mass_msun, binary_chirp_mass_msun_propagate
  interface binary_chirp_mass_msun
    module procedure binary_chirp_mass_msun_r, &
      binary_chirp_mass_msun_m
  end interface binary_chirp_mass_msun
  public :: binary_eccentricity_enhancement, binary_eccentricity_enhancement_propagate
  interface binary_eccentricity_enhancement
    module procedure &
      binary_eccentricity_enhancement_r, &
      binary_eccentricity_enhancement_m
  end interface binary_eccentricity_enhancement
  public :: binary_merger_time_yr, binary_merger_time_yr_propagate
  interface binary_merger_time_yr
    module procedure binary_merger_time_yr_r, &
      binary_merger_time_yr_m
  end interface binary_merger_time_yr
  public :: binary_stellar_hardening_time_yr, binary_stellar_hardening_time_yr_propagate
  interface binary_stellar_hardening_time_yr
    module procedure &
      binary_stellar_hardening_time_yr_r, &
      binary_stellar_hardening_time_yr_m
  end interface binary_stellar_hardening_time_yr
  public :: gw_background_characteristic_strain, gw_background_characteristic_strain_propagate
  interface gw_background_characteristic_strain
    module procedure &
      gw_background_characteristic_strain_r, &
      gw_background_characteristic_strain_m
  end interface gw_background_characteristic_strain
  public :: gw_gw_frequency_hz, gw_gw_frequency_hz_propagate
  interface gw_gw_frequency_hz
    module procedure gw_gw_frequency_hz_r, &
      gw_gw_frequency_hz_m
  end interface gw_gw_frequency_hz
  public :: gw_hellings_downs, gw_hellings_downs_propagate
  interface gw_hellings_downs
    module procedure gw_hellings_downs_r, &
      gw_hellings_downs_m
  end interface gw_hellings_downs
  public :: gw_strain_amplitude_face_on, gw_strain_amplitude_face_on_propagate
  interface gw_strain_amplitude_face_on
    module procedure gw_strain_amplitude_face_on_r, &
      gw_strain_amplitude_face_on_m
  end interface gw_strain_amplitude_face_on
  public :: remnant_final_mass_fraction, remnant_final_mass_fraction_propagate
  interface remnant_final_mass_fraction
    module procedure remnant_final_mass_fraction_r, &
      remnant_final_mass_fraction_m
  end interface remnant_final_mass_fraction
  public :: remnant_final_spin, remnant_final_spin_propagate
  interface remnant_final_spin
    module procedure remnant_final_spin_r, &
      remnant_final_spin_m
  end interface remnant_final_spin
  public :: remnant_final_spin_aligned, remnant_final_spin_aligned_propagate
  interface remnant_final_spin_aligned
    module procedure remnant_final_spin_aligned_r, &
      remnant_final_spin_aligned_m
  end interface remnant_final_spin_aligned
  public :: remnant_qnm_frequency_hz, remnant_qnm_frequency_hz_propagate
  interface remnant_qnm_frequency_hz
    module procedure remnant_qnm_frequency_hz_r, &
      remnant_qnm_frequency_hz_m
  end interface remnant_qnm_frequency_hz
  public :: remnant_qnm_quality_factor, remnant_qnm_quality_factor_propagate
  interface remnant_qnm_quality_factor
    module procedure remnant_qnm_quality_factor_r, &
      remnant_qnm_quality_factor_m
  end interface remnant_qnm_quality_factor
  public :: remnant_recoil_speed_km_s, remnant_recoil_speed_km_s_propagate
  interface remnant_recoil_speed_km_s
    module procedure remnant_recoil_speed_km_s_r, &
      remnant_recoil_speed_km_s_m
  end interface remnant_recoil_speed_km_s
  public :: orbit_eccentric_anomaly_rad, orbit_eccentric_anomaly_rad_propagate
  interface orbit_eccentric_anomaly_rad
    module procedure orbit_eccentric_anomaly_rad_r, &
      orbit_eccentric_anomaly_rad_m
  end interface orbit_eccentric_anomaly_rad
  public :: orbit_orbital_period_yr, orbit_orbital_period_yr_propagate
  interface orbit_orbital_period_yr
    module procedure orbit_orbital_period_yr_r, &
      orbit_orbital_period_yr_m
  end interface orbit_orbital_period_yr
  public :: orbit_radial_velocity_km_s, orbit_radial_velocity_km_s_propagate
  interface orbit_radial_velocity_km_s
    module procedure orbit_radial_velocity_km_s_r, &
      orbit_radial_velocity_km_s_m
  end interface orbit_radial_velocity_km_s
  public :: orbit_relativistic_redshift, orbit_relativistic_redshift_propagate
  interface orbit_relativistic_redshift
    module procedure orbit_relativistic_redshift_r, &
      orbit_relativistic_redshift_m
  end interface orbit_relativistic_redshift
  public :: orbit_roemer_delay_s, orbit_roemer_delay_s_propagate
  interface orbit_roemer_delay_s
    module procedure orbit_roemer_delay_s_r, &
      orbit_roemer_delay_s_m
  end interface orbit_roemer_delay_s
  public :: orbit_schwarzschild_precession_rad, orbit_schwarzschild_precession_rad_propagate
  interface orbit_schwarzschild_precession_rad
    module procedure &
      orbit_schwarzschild_precession_rad_r, &
      orbit_schwarzschild_precession_rad_m
  end interface orbit_schwarzschild_precession_rad
  public :: orbit_shapiro_delay_s, orbit_shapiro_delay_s_propagate
  interface orbit_shapiro_delay_s
    module procedure orbit_shapiro_delay_s_r, &
      orbit_shapiro_delay_s_m
  end interface orbit_shapiro_delay_s
  public :: orbit_sky_offset_east_arcsec, orbit_sky_offset_east_arcsec_propagate
  interface orbit_sky_offset_east_arcsec
    module procedure orbit_sky_offset_east_arcsec_r, &
      orbit_sky_offset_east_arcsec_m
  end interface orbit_sky_offset_east_arcsec
  public :: orbit_sky_offset_north_arcsec, orbit_sky_offset_north_arcsec_propagate
  interface orbit_sky_offset_north_arcsec
    module procedure orbit_sky_offset_north_arcsec_r, &
      orbit_sky_offset_north_arcsec_m
  end interface orbit_sky_offset_north_arcsec
  public :: orbit_true_anomaly_rad, orbit_true_anomaly_rad_propagate
  interface orbit_true_anomaly_rad
    module procedure orbit_true_anomaly_rad_r, &
      orbit_true_anomaly_rad_m
  end interface orbit_true_anomaly_rad

contains

  function kerr_gravitational_radius_r(mass_msun, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_gravitational_radius_with(b, mass_msun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_gravitational_radius_r

  function kerr_gravitational_radius_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_gravitational_radius_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_gravitational_radius_propagate

  function kerr_gravitational_radius_m(mass_msun, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value]
    sds = [mass_msun%std_dev]
    if (present(correlation)) then
      res = kerr_gravitational_radius_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_gravitational_radius_u(b, cmeas(mass_msun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_gravitational_radius_m

  function kerr_horizon_radius_rg_r(spin, stat, errmsg) result(res)
    real(dp), intent(in) :: spin
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_horizon_radius_rg(spin, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_horizon_radius_rg_r

  function kerr_horizon_radius_rg_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_kerr_horizon_radius_rg_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_horizon_radius_rg_propagate

  function kerr_horizon_radius_rg_m(spin, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: spin
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin%value]
    sds = [spin%std_dev]
    if (present(correlation)) then
      res = kerr_horizon_radius_rg_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_kerr_horizon_radius_rg_u(cmeas(spin), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_horizon_radius_rg_m

  function kerr_isco_efficiency_r(spin, stat, errmsg) result(res)
    real(dp), intent(in) :: spin
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_isco_efficiency(spin, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_isco_efficiency_r

  function kerr_isco_efficiency_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_kerr_isco_efficiency_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_isco_efficiency_propagate

  function kerr_isco_efficiency_m(spin, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: spin
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin%value]
    sds = [spin%std_dev]
    if (present(correlation)) then
      res = kerr_isco_efficiency_propagate(vals, sds, correlation, grad, stat=stat, errmsg=errmsg)
      return
    end if
    st = c_kerr_isco_efficiency_u(cmeas(spin), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_isco_efficiency_m

  function kerr_isco_radius_rg_r(spin, stat, errmsg) result(res)
    real(dp), intent(in) :: spin
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_isco_radius_rg(spin, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_isco_radius_rg_r

  function kerr_isco_radius_rg_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_kerr_isco_radius_rg_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_isco_radius_rg_propagate

  function kerr_isco_radius_rg_m(spin, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: spin
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin%value]
    sds = [spin%std_dev]
    if (present(correlation)) then
      res = kerr_isco_radius_rg_propagate(vals, sds, correlation, grad, stat=stat, errmsg=errmsg)
      return
    end if
    st = c_kerr_isco_radius_rg_u(cmeas(spin), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_isco_radius_rg_m

  function kerr_orbit_specific_energy_r(spin, radius_rg, stat, errmsg) result(res)
    real(dp), intent(in) :: spin
    real(dp), intent(in) :: radius_rg
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_orbit_specific_energy(spin, radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_orbit_specific_energy_r

  function kerr_orbit_specific_energy_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    st = c_kerr_orbit_specific_energy_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_orbit_specific_energy_propagate

  function kerr_orbit_specific_energy_m(spin, radius_rg, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: spin
    type(measured), intent(in) :: radius_rg
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin%value, radius_rg%value]
    sds = [spin%std_dev, radius_rg%std_dev]
    if (present(correlation)) then
      res = kerr_orbit_specific_energy_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_kerr_orbit_specific_energy_u(cmeas(spin), cmeas(radius_rg), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_orbit_specific_energy_m

  function kerr_orbital_frequency_hz_r(mass_msun, spin, radius_rg, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: spin
    real(dp), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_orbital_frequency_hz_with(b, mass_msun, spin, radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_orbital_frequency_hz_r

  function kerr_orbital_frequency_hz_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_orbital_frequency_hz_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_orbital_frequency_hz_propagate

  function kerr_orbital_frequency_hz_m(mass_msun, spin, radius_rg, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: spin
    type(measured), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, spin%value, radius_rg%value]
    sds = [mass_msun%std_dev, spin%std_dev, radius_rg%std_dev]
    if (present(correlation)) then
      res = kerr_orbital_frequency_hz_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_orbital_frequency_hz_u(b, cmeas(mass_msun), cmeas(spin), cmeas(radius_rg), cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_orbital_frequency_hz_m

  function kerr_photon_orbit_radius_rg_r(spin, stat, errmsg) result(res)
    real(dp), intent(in) :: spin
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_photon_orbit_radius_rg(spin, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_photon_orbit_radius_rg_r

  function kerr_photon_orbit_radius_rg_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_kerr_photon_orbit_radius_rg_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_photon_orbit_radius_rg_propagate

  function kerr_photon_orbit_radius_rg_m(spin, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: spin
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin%value]
    sds = [spin%std_dev]
    if (present(correlation)) then
      res = kerr_photon_orbit_radius_rg_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_kerr_photon_orbit_radius_rg_u(cmeas(spin), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_photon_orbit_radius_rg_m

  function kerr_radial_epicyclic_frequency_hz_r(mass_msun, spin, radius_rg, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: spin
    real(dp), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_radial_epicyclic_frequency_hz_with(b, mass_msun, spin, radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_radial_epicyclic_frequency_hz_r

  function kerr_radial_epicyclic_frequency_hz_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_radial_epicyclic_frequency_hz_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_radial_epicyclic_frequency_hz_propagate

  function kerr_radial_epicyclic_frequency_hz_m(mass_msun, spin, radius_rg, settings, correlation, &
      stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: spin
    type(measured), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, spin%value, radius_rg%value]
    sds = [mass_msun%std_dev, spin%std_dev, radius_rg%std_dev]
    if (present(correlation)) then
      res = kerr_radial_epicyclic_frequency_hz_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_radial_epicyclic_frequency_hz_u(b, cmeas(mass_msun), cmeas(spin), &
      cmeas(radius_rg), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_radial_epicyclic_frequency_hz_m

  function kerr_spin_from_isco_efficiency_r(efficiency, stat, errmsg) result(res)
    real(dp), intent(in) :: efficiency
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_kerr_spin_from_isco_efficiency(efficiency, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_spin_from_isco_efficiency_r

  function kerr_spin_from_isco_efficiency_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_kerr_spin_from_isco_efficiency_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_spin_from_isco_efficiency_propagate

  function kerr_spin_from_isco_efficiency_m(efficiency, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: efficiency
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [efficiency%value]
    sds = [efficiency%std_dev]
    if (present(correlation)) then
      res = kerr_spin_from_isco_efficiency_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_kerr_spin_from_isco_efficiency_u(cmeas(efficiency), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_spin_from_isco_efficiency_m

  function kerr_vertical_epicyclic_frequency_hz_r(mass_msun, spin, radius_rg, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: spin
    real(dp), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_vertical_epicyclic_frequency_hz_with(b, mass_msun, spin, radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function kerr_vertical_epicyclic_frequency_hz_r

  function kerr_vertical_epicyclic_frequency_hz_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_vertical_epicyclic_frequency_hz_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_vertical_epicyclic_frequency_hz_propagate

  function kerr_vertical_epicyclic_frequency_hz_m(mass_msun, spin, radius_rg, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: spin
    type(measured), intent(in) :: radius_rg
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, spin%value, radius_rg%value]
    sds = [mass_msun%std_dev, spin%std_dev, radius_rg%std_dev]
    if (present(correlation)) then
      res = kerr_vertical_epicyclic_frequency_hz_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_kerr_vertical_epicyclic_frequency_hz_u(b, cmeas(mass_msun), cmeas(spin), &
      cmeas(radius_rg), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function kerr_vertical_epicyclic_frequency_hz_m

  function accretion_bondi_accretion_rate_msun_yr_r(mass_msun, density, sound_speed, &
      adiabatic_index, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: density
    real(dp), intent(in) :: sound_speed
    real(dp), intent(in) :: adiabatic_index
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_accretion_rate_msun_yr_with(b, mass_msun, density, sound_speed, &
      adiabatic_index, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_bondi_accretion_rate_msun_yr_r

  function accretion_bondi_accretion_rate_msun_yr_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_accretion_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_accretion_rate_msun_yr_propagate

  function accretion_bondi_accretion_rate_msun_yr_m(mass_msun, density, sound_speed, &
      adiabatic_index, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: density
    type(measured), intent(in) :: sound_speed
    type(measured), intent(in) :: adiabatic_index
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, density%value, sound_speed%value, adiabatic_index%value]
    sds = [mass_msun%std_dev, density%std_dev, sound_speed%std_dev, adiabatic_index%std_dev]
    if (present(correlation)) then
      res = accretion_bondi_accretion_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_accretion_rate_msun_yr_u(b, cmeas(mass_msun), cmeas(density), &
      cmeas(sound_speed), cmeas(adiabatic_index), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_accretion_rate_msun_yr_m

  function accretion_bondi_eigenvalue_r(adiabatic_index, stat, errmsg) result(res)
    real(dp), intent(in) :: adiabatic_index
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_accretion_bondi_eigenvalue(adiabatic_index, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_bondi_eigenvalue_r

  function accretion_bondi_eigenvalue_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_accretion_bondi_eigenvalue_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_eigenvalue_propagate

  function accretion_bondi_eigenvalue_m(adiabatic_index, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: adiabatic_index
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [adiabatic_index%value]
    sds = [adiabatic_index%std_dev]
    if (present(correlation)) then
      res = accretion_bondi_eigenvalue_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_accretion_bondi_eigenvalue_u(cmeas(adiabatic_index), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_eigenvalue_m

  function accretion_bondi_hoyle_lyttleton_rate_msun_yr_r(mass_msun, density, sound_speed, &
      relative_speed, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: density
    real(dp), intent(in) :: sound_speed
    real(dp), intent(in) :: relative_speed
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(b, mass_msun, density, sound_speed, &
      relative_speed, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_bondi_hoyle_lyttleton_rate_msun_yr_r

  function accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(b, values, std_devs, pc, &
      gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate

  function accretion_bondi_hoyle_lyttleton_rate_msun_yr_m(mass_msun, density, sound_speed, &
      relative_speed, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: density
    type(measured), intent(in) :: sound_speed
    type(measured), intent(in) :: relative_speed
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, density%value, sound_speed%value, relative_speed%value]
    sds = [mass_msun%std_dev, density%std_dev, sound_speed%std_dev, relative_speed%std_dev]
    if (present(correlation)) then
      res = accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(b, cmeas(mass_msun), cmeas(density), &
      cmeas(sound_speed), cmeas(relative_speed), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_hoyle_lyttleton_rate_msun_yr_m

  function accretion_bondi_radius_r(mass_msun, sound_speed, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: sound_speed
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_radius_with(b, mass_msun, sound_speed, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_bondi_radius_r

  function accretion_bondi_radius_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_radius_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_radius_propagate

  function accretion_bondi_radius_m(mass_msun, sound_speed, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: sound_speed
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, sound_speed%value]
    sds = [mass_msun%std_dev, sound_speed%std_dev]
    if (present(correlation)) then
      res = accretion_bondi_radius_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_bondi_radius_u(b, cmeas(mass_msun), cmeas(sound_speed), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_bondi_radius_m

  function accretion_disc_viscous_time_yr_r(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: radius_rg
    real(dp), intent(in) :: viscosity_alpha
    real(dp), intent(in) :: aspect_ratio
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_disc_viscous_time_yr_with(b, mass_msun, radius_rg, viscosity_alpha, &
      aspect_ratio, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_disc_viscous_time_yr_r

  function accretion_disc_viscous_time_yr_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_disc_viscous_time_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_disc_viscous_time_yr_propagate

  function accretion_disc_viscous_time_yr_m(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: radius_rg
    type(measured), intent(in) :: viscosity_alpha
    type(measured), intent(in) :: aspect_ratio
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, radius_rg%value, viscosity_alpha%value, aspect_ratio%value]
    sds = [mass_msun%std_dev, radius_rg%std_dev, viscosity_alpha%std_dev, aspect_ratio%std_dev]
    if (present(correlation)) then
      res = accretion_disc_viscous_time_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_disc_viscous_time_yr_u(b, cmeas(mass_msun), cmeas(radius_rg), &
      cmeas(viscosity_alpha), cmeas(aspect_ratio), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_disc_viscous_time_yr_m

  function accretion_eddington_accretion_rate_msun_yr_r(mass_msun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_accretion_rate_msun_yr_with(b, mass_msun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_eddington_accretion_rate_msun_yr_r

  function accretion_eddington_accretion_rate_msun_yr_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_accretion_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, &
      cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_eddington_accretion_rate_msun_yr_propagate

  function accretion_eddington_accretion_rate_msun_yr_m(mass_msun, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value]
    sds = [mass_msun%std_dev]
    if (present(correlation)) then
      res = accretion_eddington_accretion_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_accretion_rate_msun_yr_u(b, cmeas(mass_msun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_eddington_accretion_rate_msun_yr_m

  function accretion_eddington_luminosity_erg_s_r(mass_msun, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_luminosity_erg_s_with(b, mass_msun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_eddington_luminosity_erg_s_r

  function accretion_eddington_luminosity_erg_s_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_luminosity_erg_s_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_eddington_luminosity_erg_s_propagate

  function accretion_eddington_luminosity_erg_s_m(mass_msun, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value]
    sds = [mass_msun%std_dev]
    if (present(correlation)) then
      res = accretion_eddington_luminosity_erg_s_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_eddington_luminosity_erg_s_u(b, cmeas(mass_msun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_eddington_luminosity_erg_s_m

  function accretion_thin_disc_flux_r(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: accretion_rate_msun_yr
    real(dp), intent(in) :: radius_rg
    real(dp), intent(in) :: inner_radius_rg
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_flux_with(b, mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_thin_disc_flux_r

  function accretion_thin_disc_flux_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_flux_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_thin_disc_flux_propagate

  function accretion_thin_disc_flux_m(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: accretion_rate_msun_yr
    type(measured), intent(in) :: radius_rg
    type(measured), intent(in) :: inner_radius_rg
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, accretion_rate_msun_yr%value, radius_rg%value, inner_radius_rg%value]
    sds = [mass_msun%std_dev, accretion_rate_msun_yr%std_dev, radius_rg%std_dev, &
      inner_radius_rg%std_dev]
    if (present(correlation)) then
      res = accretion_thin_disc_flux_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_flux_u(b, cmeas(mass_msun), cmeas(accretion_rate_msun_yr), &
      cmeas(radius_rg), cmeas(inner_radius_rg), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_thin_disc_flux_m

  function accretion_thin_disc_temperature_r(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: accretion_rate_msun_yr
    real(dp), intent(in) :: radius_rg
    real(dp), intent(in) :: inner_radius_rg
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_temperature_with(b, mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_thin_disc_temperature_r

  function accretion_thin_disc_temperature_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_temperature_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_thin_disc_temperature_propagate

  function accretion_thin_disc_temperature_m(mass_msun, accretion_rate_msun_yr, radius_rg, &
      inner_radius_rg, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: accretion_rate_msun_yr
    type(measured), intent(in) :: radius_rg
    type(measured), intent(in) :: inner_radius_rg
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, accretion_rate_msun_yr%value, radius_rg%value, inner_radius_rg%value]
    sds = [mass_msun%std_dev, accretion_rate_msun_yr%std_dev, radius_rg%std_dev, &
      inner_radius_rg%std_dev]
    if (present(correlation)) then
      res = accretion_thin_disc_temperature_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_thin_disc_temperature_u(b, cmeas(mass_msun), cmeas(accretion_rate_msun_yr), &
      cmeas(radius_rg), cmeas(inner_radius_rg), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_thin_disc_temperature_m

  function accretion_toomre_q_gas_r(sound_speed, epicyclic_frequency, surface_density, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: sound_speed
    real(dp), intent(in) :: epicyclic_frequency
    real(dp), intent(in) :: surface_density
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_toomre_q_gas_with(b, sound_speed, epicyclic_frequency, surface_density, out, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function accretion_toomre_q_gas_r

  function accretion_toomre_q_gas_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_toomre_q_gas_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_toomre_q_gas_propagate

  function accretion_toomre_q_gas_m(sound_speed, epicyclic_frequency, surface_density, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: sound_speed
    type(measured), intent(in) :: epicyclic_frequency
    type(measured), intent(in) :: surface_density
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [sound_speed%value, epicyclic_frequency%value, surface_density%value]
    sds = [sound_speed%std_dev, epicyclic_frequency%std_dev, surface_density%std_dev]
    if (present(correlation)) then
      res = accretion_toomre_q_gas_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_accretion_toomre_q_gas_u(b, cmeas(sound_speed), cmeas(epicyclic_frequency), &
      cmeas(surface_density), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function accretion_toomre_q_gas_m

  function winds_energy_driven_outflow_speed_km_s_r(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, adiabatic_index, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: velocity_dispersion_km_s
    real(dp), intent(in) :: eddington_ratio
    real(dp), intent(in) :: gas_fraction_ratio
    real(dp), intent(in) :: adiabatic_index
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_outflow_speed_km_s_with(b, velocity_dispersion_km_s, &
      eddington_ratio, gas_fraction_ratio, adiabatic_index, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function winds_energy_driven_outflow_speed_km_s_r

  function winds_energy_driven_outflow_speed_km_s_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_outflow_speed_km_s_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_energy_driven_outflow_speed_km_s_propagate

  function winds_energy_driven_outflow_speed_km_s_m(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, adiabatic_index, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: velocity_dispersion_km_s
    type(measured), intent(in) :: eddington_ratio
    type(measured), intent(in) :: gas_fraction_ratio
    type(measured), intent(in) :: adiabatic_index
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [velocity_dispersion_km_s%value, eddington_ratio%value, gas_fraction_ratio%value, &
      adiabatic_index%value]
    sds = [velocity_dispersion_km_s%std_dev, eddington_ratio%std_dev, gas_fraction_ratio%std_dev, &
      adiabatic_index%std_dev]
    if (present(correlation)) then
      res = winds_energy_driven_outflow_speed_km_s_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_outflow_speed_km_s_u(b, cmeas(velocity_dispersion_km_s), &
      cmeas(eddington_ratio), cmeas(gas_fraction_ratio), cmeas(adiabatic_index), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_energy_driven_outflow_speed_km_s_m

  function winds_energy_driven_shell_speed_km_s_r(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: velocity_dispersion_km_s
    real(dp), intent(in) :: eddington_ratio
    real(dp), intent(in) :: gas_fraction_ratio
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_shell_speed_km_s_with(b, velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function winds_energy_driven_shell_speed_km_s_r

  function winds_energy_driven_shell_speed_km_s_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_shell_speed_km_s_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_energy_driven_shell_speed_km_s_propagate

  function winds_energy_driven_shell_speed_km_s_m(velocity_dispersion_km_s, eddington_ratio, &
      gas_fraction_ratio, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: velocity_dispersion_km_s
    type(measured), intent(in) :: eddington_ratio
    type(measured), intent(in) :: gas_fraction_ratio
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [velocity_dispersion_km_s%value, eddington_ratio%value, gas_fraction_ratio%value]
    sds = [velocity_dispersion_km_s%std_dev, eddington_ratio%std_dev, gas_fraction_ratio%std_dev]
    if (present(correlation)) then
      res = winds_energy_driven_shell_speed_km_s_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_energy_driven_shell_speed_km_s_u(b, cmeas(velocity_dispersion_km_s), &
      cmeas(eddington_ratio), cmeas(gas_fraction_ratio), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_energy_driven_shell_speed_km_s_m

  function winds_momentum_driven_critical_mass_msun_r(velocity_dispersion_km_s, gas_fraction, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: velocity_dispersion_km_s
    real(dp), intent(in) :: gas_fraction
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_momentum_driven_critical_mass_msun_with(b, velocity_dispersion_km_s, &
      gas_fraction, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function winds_momentum_driven_critical_mass_msun_r

  function winds_momentum_driven_critical_mass_msun_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_momentum_driven_critical_mass_msun_propagate(b, values, std_devs, pc, gradient, &
      cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_momentum_driven_critical_mass_msun_propagate

  function winds_momentum_driven_critical_mass_msun_m(velocity_dispersion_km_s, gas_fraction, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: velocity_dispersion_km_s
    type(measured), intent(in) :: gas_fraction
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [velocity_dispersion_km_s%value, gas_fraction%value]
    sds = [velocity_dispersion_km_s%std_dev, gas_fraction%std_dev]
    if (present(correlation)) then
      res = winds_momentum_driven_critical_mass_msun_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_winds_momentum_driven_critical_mass_msun_u(b, cmeas(velocity_dispersion_km_s), &
      cmeas(gas_fraction), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function winds_momentum_driven_critical_mass_msun_m

  function subgrid_black_hole_growth_rate_msun_yr_r(accretion_rate_msun_yr, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: accretion_rate_msun_yr
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_black_hole_growth_rate_msun_yr_with(b, accretion_rate_msun_yr, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function subgrid_black_hole_growth_rate_msun_yr_r

  function subgrid_black_hole_growth_rate_msun_yr_propagate(values, std_devs, correlation, &
      gradient, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_black_hole_growth_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_black_hole_growth_rate_msun_yr_propagate

  function subgrid_black_hole_growth_rate_msun_yr_m(accretion_rate_msun_yr, settings, correlation, &
      stat, errmsg) result(res)
    type(measured), intent(in) :: accretion_rate_msun_yr
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [accretion_rate_msun_yr%value]
    sds = [accretion_rate_msun_yr%std_dev]
    if (present(correlation)) then
      res = subgrid_black_hole_growth_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_black_hole_growth_rate_msun_yr_u(b, cmeas(accretion_rate_msun_yr), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_black_hole_growth_rate_msun_yr_m

  function subgrid_capped_bondi_rate_msun_yr_r(mass_msun, density, sound_speed, relative_speed, &
      boost_factor, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: density
    real(dp), intent(in) :: sound_speed
    real(dp), intent(in) :: relative_speed
    real(dp), intent(in) :: boost_factor
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_capped_bondi_rate_msun_yr_with(b, mass_msun, density, sound_speed, &
      relative_speed, boost_factor, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function subgrid_capped_bondi_rate_msun_yr_r

  function subgrid_capped_bondi_rate_msun_yr_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(5), std_devs(5)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(5)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(25)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 5 .or. size(correlation, 2) /= 5) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 5 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [25])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_capped_bondi_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_capped_bondi_rate_msun_yr_propagate

  function subgrid_capped_bondi_rate_msun_yr_m(mass_msun, density, sound_speed, relative_speed, &
      boost_factor, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: density
    type(measured), intent(in) :: sound_speed
    type(measured), intent(in) :: relative_speed
    type(measured), intent(in) :: boost_factor
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(5), vals(5), sds(5)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, density%value, sound_speed%value, relative_speed%value, &
      boost_factor%value]
    sds = [mass_msun%std_dev, density%std_dev, sound_speed%std_dev, relative_speed%std_dev, &
      boost_factor%std_dev]
    if (present(correlation)) then
      res = subgrid_capped_bondi_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_capped_bondi_rate_msun_yr_u(b, cmeas(mass_msun), cmeas(density), &
      cmeas(sound_speed), cmeas(relative_speed), cmeas(boost_factor), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_capped_bondi_rate_msun_yr_m

  function subgrid_density_boost_factor_r(hydrogen_density_cm3, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: hydrogen_density_cm3
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_density_boost_factor_with(b, hydrogen_density_cm3, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function subgrid_density_boost_factor_r

  function subgrid_density_boost_factor_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_density_boost_factor_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_density_boost_factor_propagate

  function subgrid_density_boost_factor_m(hydrogen_density_cm3, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: hydrogen_density_cm3
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [hydrogen_density_cm3%value]
    sds = [hydrogen_density_cm3%std_dev]
    if (present(correlation)) then
      res = subgrid_density_boost_factor_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_density_boost_factor_u(b, cmeas(hydrogen_density_cm3), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_density_boost_factor_m

  function subgrid_rotation_limited_accretion_factor_r(sound_speed, rotation_speed, &
      viscosity_parameter, stat, errmsg) result(res)
    real(dp), intent(in) :: sound_speed
    real(dp), intent(in) :: rotation_speed
    real(dp), intent(in) :: viscosity_parameter
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, &
      viscosity_parameter, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function subgrid_rotation_limited_accretion_factor_r

  function subgrid_rotation_limited_accretion_factor_propagate(values, std_devs, correlation, &
      gradient, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    st = c_subgrid_rotation_limited_accretion_factor_propagate(values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_rotation_limited_accretion_factor_propagate

  function subgrid_rotation_limited_accretion_factor_m(sound_speed, rotation_speed, &
      viscosity_parameter, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: sound_speed
    type(measured), intent(in) :: rotation_speed
    type(measured), intent(in) :: viscosity_parameter
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [sound_speed%value, rotation_speed%value, viscosity_parameter%value]
    sds = [sound_speed%std_dev, rotation_speed%std_dev, viscosity_parameter%std_dev]
    if (present(correlation)) then
      res = subgrid_rotation_limited_accretion_factor_propagate(vals, sds, correlation, grad, &
      stat=stat, errmsg=errmsg)
      return
    end if
    st = c_subgrid_rotation_limited_accretion_factor_u(cmeas(sound_speed), cmeas(rotation_speed), &
      cmeas(viscosity_parameter), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_rotation_limited_accretion_factor_m

  function subgrid_thermal_feedback_power_erg_s_r(accretion_rate_msun_yr, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: accretion_rate_msun_yr
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_thermal_feedback_power_erg_s_with(b, accretion_rate_msun_yr, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function subgrid_thermal_feedback_power_erg_s_r

  function subgrid_thermal_feedback_power_erg_s_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_thermal_feedback_power_erg_s_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_thermal_feedback_power_erg_s_propagate

  function subgrid_thermal_feedback_power_erg_s_m(accretion_rate_msun_yr, settings, correlation, &
      stat, errmsg) result(res)
    type(measured), intent(in) :: accretion_rate_msun_yr
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [accretion_rate_msun_yr%value]
    sds = [accretion_rate_msun_yr%std_dev]
    if (present(correlation)) then
      res = subgrid_thermal_feedback_power_erg_s_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_subgrid_thermal_feedback_power_erg_s_u(b, cmeas(accretion_rate_msun_yr), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function subgrid_thermal_feedback_power_erg_s_m

  function tde_debris_energy_spread_r(mass_msun, star_mass_msun, star_radius_rsun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_debris_energy_spread_with(b, mass_msun, star_mass_msun, star_radius_rsun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_debris_energy_spread_r

  function tde_debris_energy_spread_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_debris_energy_spread_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_debris_energy_spread_propagate

  function tde_debris_energy_spread_m(mass_msun, star_mass_msun, star_radius_rsun, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_debris_energy_spread_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_debris_energy_spread_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_debris_energy_spread_m

  function tde_fallback_rate_msun_yr_r(time_yr, mass_msun, star_mass_msun, star_radius_rsun, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: time_yr
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_rate_msun_yr_with(b, time_yr, mass_msun, star_mass_msun, star_radius_rsun, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_fallback_rate_msun_yr_r

  function tde_fallback_rate_msun_yr_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_fallback_rate_msun_yr_propagate

  function tde_fallback_rate_msun_yr_m(time_yr, mass_msun, star_mass_msun, star_radius_rsun, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: time_yr
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [time_yr%value, mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [time_yr%std_dev, mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_fallback_rate_msun_yr_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_rate_msun_yr_u(b, cmeas(time_yr), cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_fallback_rate_msun_yr_m

  function tde_fallback_time_yr_r(mass_msun, star_mass_msun, star_radius_rsun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_time_yr_with(b, mass_msun, star_mass_msun, star_radius_rsun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_fallback_time_yr_r

  function tde_fallback_time_yr_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_time_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_fallback_time_yr_propagate

  function tde_fallback_time_yr_m(mass_msun, star_mass_msun, star_radius_rsun, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_fallback_time_yr_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_fallback_time_yr_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_fallback_time_yr_m

  function tde_hills_mass_msun_r(star_mass_msun, star_radius_rsun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_hills_mass_msun_with(b, star_mass_msun, star_radius_rsun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_hills_mass_msun_r

  function tde_hills_mass_msun_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_hills_mass_msun_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_hills_mass_msun_propagate

  function tde_hills_mass_msun_m(star_mass_msun, star_radius_rsun, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [star_mass_msun%value, star_radius_rsun%value]
    sds = [star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_hills_mass_msun_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_hills_mass_msun_u(b, cmeas(star_mass_msun), cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_hills_mass_msun_m

  function tde_peak_fallback_eddington_ratio_r(mass_msun, star_mass_msun, star_radius_rsun, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_eddington_ratio_with(b, mass_msun, star_mass_msun, star_radius_rsun, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_peak_fallback_eddington_ratio_r

  function tde_peak_fallback_eddington_ratio_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_eddington_ratio_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_peak_fallback_eddington_ratio_propagate

  function tde_peak_fallback_eddington_ratio_m(mass_msun, star_mass_msun, star_radius_rsun, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_peak_fallback_eddington_ratio_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_eddington_ratio_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_peak_fallback_eddington_ratio_m

  function tde_peak_fallback_rate_msun_yr_r(mass_msun, star_mass_msun, star_radius_rsun, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_rate_msun_yr_with(b, mass_msun, star_mass_msun, star_radius_rsun, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_peak_fallback_rate_msun_yr_r

  function tde_peak_fallback_rate_msun_yr_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_rate_msun_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_peak_fallback_rate_msun_yr_propagate

  function tde_peak_fallback_rate_msun_yr_m(mass_msun, star_mass_msun, star_radius_rsun, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_peak_fallback_rate_msun_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_peak_fallback_rate_msun_yr_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_peak_fallback_rate_msun_yr_m

  function tde_penetration_factor_r(mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    real(dp), intent(in) :: pericentre_radius
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_penetration_factor_with(b, mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_penetration_factor_r

  function tde_penetration_factor_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_penetration_factor_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_penetration_factor_propagate

  function tde_penetration_factor_m(mass_msun, star_mass_msun, star_radius_rsun, &
      pericentre_radius, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(measured), intent(in) :: pericentre_radius
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value, &
      pericentre_radius%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev, &
      pericentre_radius%std_dev]
    if (present(correlation)) then
      res = tde_penetration_factor_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_penetration_factor_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cmeas(pericentre_radius), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_penetration_factor_m

  function tde_super_eddington_end_time_yr_r(mass_msun, star_mass_msun, star_radius_rsun, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_super_eddington_end_time_yr_with(b, mass_msun, star_mass_msun, star_radius_rsun, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_super_eddington_end_time_yr_r

  function tde_super_eddington_end_time_yr_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_super_eddington_end_time_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_super_eddington_end_time_yr_propagate

  function tde_super_eddington_end_time_yr_m(mass_msun, star_mass_msun, star_radius_rsun, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_super_eddington_end_time_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_super_eddington_end_time_yr_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_super_eddington_end_time_yr_m

  function tde_tidal_radius_r(mass_msun, star_mass_msun, star_radius_rsun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_with(b, mass_msun, star_mass_msun, star_radius_rsun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_tidal_radius_r

  function tde_tidal_radius_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_tidal_radius_propagate

  function tde_tidal_radius_m(mass_msun, star_mass_msun, star_radius_rsun, settings, correlation, &
      stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_tidal_radius_propagate(vals, sds, correlation, grad, settings=settings, stat=stat, &
      errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_u(b, cmeas(mass_msun), cmeas(star_mass_msun), cmeas(star_radius_rsun), &
      cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_tidal_radius_m

  function tde_tidal_radius_rg_r(mass_msun, star_mass_msun, star_radius_rsun, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: star_mass_msun
    real(dp), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_rg_with(b, mass_msun, star_mass_msun, star_radius_rsun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function tde_tidal_radius_rg_r

  function tde_tidal_radius_rg_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_rg_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_tidal_radius_rg_propagate

  function tde_tidal_radius_rg_m(mass_msun, star_mass_msun, star_radius_rsun, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: star_mass_msun
    type(measured), intent(in) :: star_radius_rsun
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, star_mass_msun%value, star_radius_rsun%value]
    sds = [mass_msun%std_dev, star_mass_msun%std_dev, star_radius_rsun%std_dev]
    if (present(correlation)) then
      res = tde_tidal_radius_rg_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_tde_tidal_radius_rg_u(b, cmeas(mass_msun), cmeas(star_mass_msun), &
      cmeas(star_radius_rsun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function tde_tidal_radius_rg_m

  function binary_chirp_mass_msun_r(mass1_msun, mass2_msun, stat, errmsg) result(res)
    real(dp), intent(in) :: mass1_msun
    real(dp), intent(in) :: mass2_msun
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_binary_chirp_mass_msun(mass1_msun, mass2_msun, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function binary_chirp_mass_msun_r

  function binary_chirp_mass_msun_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    st = c_binary_chirp_mass_msun_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_chirp_mass_msun_propagate

  function binary_chirp_mass_msun_m(mass1_msun, mass2_msun, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass1_msun
    type(measured), intent(in) :: mass2_msun
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass1_msun%value, mass2_msun%value]
    sds = [mass1_msun%std_dev, mass2_msun%std_dev]
    if (present(correlation)) then
      res = binary_chirp_mass_msun_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_binary_chirp_mass_msun_u(cmeas(mass1_msun), cmeas(mass2_msun), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_chirp_mass_msun_m

  function binary_eccentricity_enhancement_r(eccentricity, stat, errmsg) result(res)
    real(dp), intent(in) :: eccentricity
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_binary_eccentricity_enhancement(eccentricity, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function binary_eccentricity_enhancement_r

  function binary_eccentricity_enhancement_propagate(values, std_devs, correlation, gradient, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_binary_eccentricity_enhancement_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_eccentricity_enhancement_propagate

  function binary_eccentricity_enhancement_m(eccentricity, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: eccentricity
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [eccentricity%value]
    sds = [eccentricity%std_dev]
    if (present(correlation)) then
      res = binary_eccentricity_enhancement_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_binary_eccentricity_enhancement_u(cmeas(eccentricity), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_eccentricity_enhancement_m

  function binary_merger_time_yr_r(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass1_msun
    real(dp), intent(in) :: mass2_msun
    real(dp), intent(in) :: semi_major_axis_pc
    real(dp), intent(in) :: eccentricity
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_merger_time_yr_with(b, mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function binary_merger_time_yr_r

  function binary_merger_time_yr_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_merger_time_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_merger_time_yr_propagate

  function binary_merger_time_yr_m(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass1_msun
    type(measured), intent(in) :: mass2_msun
    type(measured), intent(in) :: semi_major_axis_pc
    type(measured), intent(in) :: eccentricity
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass1_msun%value, mass2_msun%value, semi_major_axis_pc%value, eccentricity%value]
    sds = [mass1_msun%std_dev, mass2_msun%std_dev, semi_major_axis_pc%std_dev, &
      eccentricity%std_dev]
    if (present(correlation)) then
      res = binary_merger_time_yr_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_merger_time_yr_u(b, cmeas(mass1_msun), cmeas(mass2_msun), &
      cmeas(semi_major_axis_pc), cmeas(eccentricity), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_merger_time_yr_m

  function binary_stellar_hardening_time_yr_r(semi_major_axis_pc, stellar_density_msun_pc3, &
      velocity_dispersion_km_s, hardening_rate, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: semi_major_axis_pc
    real(dp), intent(in) :: stellar_density_msun_pc3
    real(dp), intent(in) :: velocity_dispersion_km_s
    real(dp), intent(in) :: hardening_rate
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_stellar_hardening_time_yr_with(b, semi_major_axis_pc, stellar_density_msun_pc3, &
      velocity_dispersion_km_s, hardening_rate, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function binary_stellar_hardening_time_yr_r

  function binary_stellar_hardening_time_yr_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_stellar_hardening_time_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_stellar_hardening_time_yr_propagate

  function binary_stellar_hardening_time_yr_m(semi_major_axis_pc, stellar_density_msun_pc3, &
      velocity_dispersion_km_s, hardening_rate, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: semi_major_axis_pc
    type(measured), intent(in) :: stellar_density_msun_pc3
    type(measured), intent(in) :: velocity_dispersion_km_s
    type(measured), intent(in) :: hardening_rate
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [semi_major_axis_pc%value, stellar_density_msun_pc3%value, &
      velocity_dispersion_km_s%value, hardening_rate%value]
    sds = [semi_major_axis_pc%std_dev, stellar_density_msun_pc3%std_dev, &
      velocity_dispersion_km_s%std_dev, hardening_rate%std_dev]
    if (present(correlation)) then
      res = binary_stellar_hardening_time_yr_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_binary_stellar_hardening_time_yr_u(b, cmeas(semi_major_axis_pc), &
      cmeas(stellar_density_msun_pc3), cmeas(velocity_dispersion_km_s), cmeas(hardening_rate), cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function binary_stellar_hardening_time_yr_m

  function gw_background_characteristic_strain_r(frequency_hz, amplitude, reference_frequency_hz, &
      spectral_exponent, stat, errmsg) result(res)
    real(dp), intent(in) :: frequency_hz
    real(dp), intent(in) :: amplitude
    real(dp), intent(in) :: reference_frequency_hz
    real(dp), intent(in) :: spectral_exponent
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, &
      spectral_exponent, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function gw_background_characteristic_strain_r

  function gw_background_characteristic_strain_propagate(values, std_devs, correlation, gradient, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    st = c_gw_background_characteristic_strain_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_background_characteristic_strain_propagate

  function gw_background_characteristic_strain_m(frequency_hz, amplitude, reference_frequency_hz, &
      spectral_exponent, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: frequency_hz
    type(measured), intent(in) :: amplitude
    type(measured), intent(in) :: reference_frequency_hz
    type(measured), intent(in) :: spectral_exponent
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [frequency_hz%value, amplitude%value, reference_frequency_hz%value, &
      spectral_exponent%value]
    sds = [frequency_hz%std_dev, amplitude%std_dev, reference_frequency_hz%std_dev, &
      spectral_exponent%std_dev]
    if (present(correlation)) then
      res = gw_background_characteristic_strain_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_gw_background_characteristic_strain_u(cmeas(frequency_hz), cmeas(amplitude), &
      cmeas(reference_frequency_hz), cmeas(spectral_exponent), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_background_characteristic_strain_m

  function gw_gw_frequency_hz_r(orbital_period_yr, redshift, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: orbital_period_yr
    real(dp), intent(in) :: redshift
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_gw_frequency_hz_with(b, orbital_period_yr, redshift, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function gw_gw_frequency_hz_r

  function gw_gw_frequency_hz_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_gw_frequency_hz_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_gw_frequency_hz_propagate

  function gw_gw_frequency_hz_m(orbital_period_yr, redshift, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: orbital_period_yr
    type(measured), intent(in) :: redshift
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [orbital_period_yr%value, redshift%value]
    sds = [orbital_period_yr%std_dev, redshift%std_dev]
    if (present(correlation)) then
      res = gw_gw_frequency_hz_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_gw_frequency_hz_u(b, cmeas(orbital_period_yr), cmeas(redshift), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_gw_frequency_hz_m

  function gw_hellings_downs_r(separation_rad, stat, errmsg) result(res)
    real(dp), intent(in) :: separation_rad
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_gw_hellings_downs(separation_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function gw_hellings_downs_r

  function gw_hellings_downs_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_gw_hellings_downs_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_hellings_downs_propagate

  function gw_hellings_downs_m(separation_rad, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: separation_rad
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [separation_rad%value]
    sds = [separation_rad%std_dev]
    if (present(correlation)) then
      res = gw_hellings_downs_propagate(vals, sds, correlation, grad, stat=stat, errmsg=errmsg)
      return
    end if
    st = c_gw_hellings_downs_u(cmeas(separation_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_hellings_downs_m

  function gw_strain_amplitude_face_on_r(chirp_mass_msun, gw_frequency_hz, distance_mpc, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: chirp_mass_msun
    real(dp), intent(in) :: gw_frequency_hz
    real(dp), intent(in) :: distance_mpc
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_strain_amplitude_face_on_with(b, chirp_mass_msun, gw_frequency_hz, distance_mpc, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function gw_strain_amplitude_face_on_r

  function gw_strain_amplitude_face_on_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_strain_amplitude_face_on_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_strain_amplitude_face_on_propagate

  function gw_strain_amplitude_face_on_m(chirp_mass_msun, gw_frequency_hz, distance_mpc, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: chirp_mass_msun
    type(measured), intent(in) :: gw_frequency_hz
    type(measured), intent(in) :: distance_mpc
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [chirp_mass_msun%value, gw_frequency_hz%value, distance_mpc%value]
    sds = [chirp_mass_msun%std_dev, gw_frequency_hz%std_dev, distance_mpc%std_dev]
    if (present(correlation)) then
      res = gw_strain_amplitude_face_on_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_gw_strain_amplitude_face_on_u(b, cmeas(chirp_mass_msun), cmeas(gw_frequency_hz), &
      cmeas(distance_mpc), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function gw_strain_amplitude_face_on_m

  function remnant_final_mass_fraction_r(mass_ratio, spin1_parallel, spin2_parallel, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: mass_ratio
    real(dp), intent(in) :: spin1_parallel
    real(dp), intent(in) :: spin2_parallel
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_mass_fraction_with(b, mass_ratio, spin1_parallel, spin2_parallel, out, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_final_mass_fraction_r

  function remnant_final_mass_fraction_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_mass_fraction_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_mass_fraction_propagate

  function remnant_final_mass_fraction_m(mass_ratio, spin1_parallel, spin2_parallel, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_ratio
    type(measured), intent(in) :: spin1_parallel
    type(measured), intent(in) :: spin2_parallel
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_ratio%value, spin1_parallel%value, spin2_parallel%value]
    sds = [mass_ratio%std_dev, spin1_parallel%std_dev, spin2_parallel%std_dev]
    if (present(correlation)) then
      res = remnant_final_mass_fraction_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_mass_fraction_u(b, cmeas(mass_ratio), cmeas(spin1_parallel), &
      cmeas(spin2_parallel), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_mass_fraction_m

  function remnant_final_spin_r(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_ratio
    real(dp), intent(in) :: spin1
    real(dp), intent(in) :: spin2
    real(dp), intent(in) :: tilt1_rad
    real(dp), intent(in) :: tilt2_rad
    real(dp), intent(in) :: delta_phi_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_with(b, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_final_spin_r

  function remnant_final_spin_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(6), std_devs(6)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(6)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(36)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 6 .or. size(correlation, 2) /= 6) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 6 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [36])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_spin_propagate

  function remnant_final_spin_m(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_ratio
    type(measured), intent(in) :: spin1
    type(measured), intent(in) :: spin2
    type(measured), intent(in) :: tilt1_rad
    type(measured), intent(in) :: tilt2_rad
    type(measured), intent(in) :: delta_phi_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(6), vals(6), sds(6)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_ratio%value, spin1%value, spin2%value, tilt1_rad%value, tilt2_rad%value, &
      delta_phi_rad%value]
    sds = [mass_ratio%std_dev, spin1%std_dev, spin2%std_dev, tilt1_rad%std_dev, tilt2_rad%std_dev, &
      delta_phi_rad%std_dev]
    if (present(correlation)) then
      res = remnant_final_spin_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_u(b, cmeas(mass_ratio), cmeas(spin1), cmeas(spin2), &
      cmeas(tilt1_rad), cmeas(tilt2_rad), cmeas(delta_phi_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_spin_m

  function remnant_final_spin_aligned_r(mass_ratio, spin1_parallel, spin2_parallel, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: mass_ratio
    real(dp), intent(in) :: spin1_parallel
    real(dp), intent(in) :: spin2_parallel
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_aligned_with(b, mass_ratio, spin1_parallel, spin2_parallel, out, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_final_spin_aligned_r

  function remnant_final_spin_aligned_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_aligned_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_spin_aligned_propagate

  function remnant_final_spin_aligned_m(mass_ratio, spin1_parallel, spin2_parallel, settings, &
      correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_ratio
    type(measured), intent(in) :: spin1_parallel
    type(measured), intent(in) :: spin2_parallel
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_ratio%value, spin1_parallel%value, spin2_parallel%value]
    sds = [mass_ratio%std_dev, spin1_parallel%std_dev, spin2_parallel%std_dev]
    if (present(correlation)) then
      res = remnant_final_spin_aligned_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_final_spin_aligned_u(b, cmeas(mass_ratio), cmeas(spin1_parallel), &
      cmeas(spin2_parallel), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_final_spin_aligned_m

  function remnant_qnm_frequency_hz_r(mode_key, mass_final_msun, spin_final, settings, stat, &
      errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    real(dp), intent(in) :: mass_final_msun
    real(dp), intent(in) :: spin_final
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_qnm_frequency_hz_with(b, mode_key, int(len(mode_key), c_size_t), &
      mass_final_msun, spin_final, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_qnm_frequency_hz_r

  function remnant_qnm_frequency_hz_propagate(mode_key, values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_qnm_frequency_hz_propagate(b, mode_key, int(len(mode_key), c_size_t), values, &
      std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_qnm_frequency_hz_propagate

  function remnant_qnm_frequency_hz_m(mode_key, mass_final_msun, spin_final, settings, &
      correlation, stat, errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    type(measured), intent(in) :: mass_final_msun
    type(measured), intent(in) :: spin_final
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_final_msun%value, spin_final%value]
    sds = [mass_final_msun%std_dev, spin_final%std_dev]
    if (present(correlation)) then
      res = remnant_qnm_frequency_hz_propagate(mode_key, vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_qnm_frequency_hz_u(b, mode_key, int(len(mode_key), c_size_t), &
      cmeas(mass_final_msun), cmeas(spin_final), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_qnm_frequency_hz_m

  function remnant_qnm_quality_factor_r(mode_key, spin_final, stat, errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    real(dp), intent(in) :: spin_final
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_remnant_qnm_quality_factor(mode_key, int(len(mode_key), c_size_t), spin_final, out, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_qnm_quality_factor_r

  function remnant_qnm_quality_factor_propagate(mode_key, values, std_devs, correlation, gradient, &
      stat, errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    real(dp), intent(in) :: values(1), std_devs(1)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(1)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(1)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 1 .or. size(correlation, 2) /= 1) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 1 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [1])
      pc = c_loc(flat)
    end if
    st = c_remnant_qnm_quality_factor_propagate(mode_key, int(len(mode_key), c_size_t), values, &
      std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_qnm_quality_factor_propagate

  function remnant_qnm_quality_factor_m(mode_key, spin_final, correlation, stat, &
      errmsg) result(res)
    character(len=*), intent(in) :: mode_key
    type(measured), intent(in) :: spin_final
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(1), vals(1), sds(1)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [spin_final%value]
    sds = [spin_final%std_dev]
    if (present(correlation)) then
      res = remnant_qnm_quality_factor_propagate(mode_key, vals, sds, correlation, grad, &
      stat=stat, errmsg=errmsg)
      return
    end if
    st = c_remnant_qnm_quality_factor_u(mode_key, int(len(mode_key), c_size_t), cmeas(spin_final), &
      cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_qnm_quality_factor_m

  function remnant_recoil_speed_km_s_r(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, phase_rad, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_ratio
    real(dp), intent(in) :: spin1
    real(dp), intent(in) :: spin2
    real(dp), intent(in) :: tilt1_rad
    real(dp), intent(in) :: tilt2_rad
    real(dp), intent(in) :: delta_phi_rad
    real(dp), intent(in) :: phase_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_recoil_speed_km_s_with(b, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, phase_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function remnant_recoil_speed_km_s_r

  function remnant_recoil_speed_km_s_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(7), std_devs(7)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(7)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(49)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 7 .or. size(correlation, 2) /= 7) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 7 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [49])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_recoil_speed_km_s_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_recoil_speed_km_s_propagate

  function remnant_recoil_speed_km_s_m(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, &
      delta_phi_rad, phase_rad, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_ratio
    type(measured), intent(in) :: spin1
    type(measured), intent(in) :: spin2
    type(measured), intent(in) :: tilt1_rad
    type(measured), intent(in) :: tilt2_rad
    type(measured), intent(in) :: delta_phi_rad
    type(measured), intent(in) :: phase_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(7), vals(7), sds(7)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_ratio%value, spin1%value, spin2%value, tilt1_rad%value, tilt2_rad%value, &
      delta_phi_rad%value, phase_rad%value]
    sds = [mass_ratio%std_dev, spin1%std_dev, spin2%std_dev, tilt1_rad%std_dev, tilt2_rad%std_dev, &
      delta_phi_rad%std_dev, phase_rad%std_dev]
    if (present(correlation)) then
      res = remnant_recoil_speed_km_s_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_remnant_recoil_speed_km_s_u(b, cmeas(mass_ratio), cmeas(spin1), cmeas(spin2), &
      cmeas(tilt1_rad), cmeas(tilt2_rad), cmeas(delta_phi_rad), cmeas(phase_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function remnant_recoil_speed_km_s_m

  function orbit_eccentric_anomaly_rad_r(mean_anomaly_rad, eccentricity, stat, errmsg) result(res)
    real(dp), intent(in) :: mean_anomaly_rad
    real(dp), intent(in) :: eccentricity
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_eccentric_anomaly_rad_r

  function orbit_eccentric_anomaly_rad_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    st = c_orbit_eccentric_anomaly_rad_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_eccentric_anomaly_rad_propagate

  function orbit_eccentric_anomaly_rad_m(mean_anomaly_rad, eccentricity, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mean_anomaly_rad
    type(measured), intent(in) :: eccentricity
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mean_anomaly_rad%value, eccentricity%value]
    sds = [mean_anomaly_rad%std_dev, eccentricity%std_dev]
    if (present(correlation)) then
      res = orbit_eccentric_anomaly_rad_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_orbit_eccentric_anomaly_rad_u(cmeas(mean_anomaly_rad), cmeas(eccentricity), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_eccentric_anomaly_rad_m

  function orbit_orbital_period_yr_r(mass_msun, semi_major_axis_au, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: semi_major_axis_au
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_orbital_period_yr_with(b, mass_msun, semi_major_axis_au, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_orbital_period_yr_r

  function orbit_orbital_period_yr_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_orbital_period_yr_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_orbital_period_yr_propagate

  function orbit_orbital_period_yr_m(mass_msun, semi_major_axis_au, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: semi_major_axis_au
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, semi_major_axis_au%value]
    sds = [mass_msun%std_dev, semi_major_axis_au%std_dev]
    if (present(correlation)) then
      res = orbit_orbital_period_yr_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_orbital_period_yr_u(b, cmeas(mass_msun), cmeas(semi_major_axis_au), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_orbital_period_yr_m

  function orbit_radial_velocity_km_s_r(mass_msun, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: semi_major_axis_au
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: inclination_rad
    real(dp), intent(in) :: pericentre_rad
    real(dp), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_radial_velocity_km_s_with(b, mass_msun, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_radial_velocity_km_s_r

  function orbit_radial_velocity_km_s_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(6), std_devs(6)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(6)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(36)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 6 .or. size(correlation, 2) /= 6) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 6 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [36])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_radial_velocity_km_s_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_radial_velocity_km_s_propagate

  function orbit_radial_velocity_km_s_m(mass_msun, semi_major_axis_au, eccentricity, &
      inclination_rad, pericentre_rad, eccentric_anomaly_rad, settings, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: semi_major_axis_au
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: inclination_rad
    type(measured), intent(in) :: pericentre_rad
    type(measured), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(6), vals(6), sds(6)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, semi_major_axis_au%value, eccentricity%value, inclination_rad%value, &
      pericentre_rad%value, eccentric_anomaly_rad%value]
    sds = [mass_msun%std_dev, semi_major_axis_au%std_dev, eccentricity%std_dev, &
      inclination_rad%std_dev, pericentre_rad%std_dev, eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_radial_velocity_km_s_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_radial_velocity_km_s_u(b, cmeas(mass_msun), cmeas(semi_major_axis_au), &
      cmeas(eccentricity), cmeas(inclination_rad), cmeas(pericentre_rad), &
      cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_radial_velocity_km_s_m

  function orbit_relativistic_redshift_r(mass_msun, semi_major_axis_au, eccentricity, &
      eccentric_anomaly_rad, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: semi_major_axis_au
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_relativistic_redshift_with(b, mass_msun, semi_major_axis_au, eccentricity, &
      eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_relativistic_redshift_r

  function orbit_relativistic_redshift_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(4), std_devs(4)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(4)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(16)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 4 .or. size(correlation, 2) /= 4) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 4 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [16])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_relativistic_redshift_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_relativistic_redshift_propagate

  function orbit_relativistic_redshift_m(mass_msun, semi_major_axis_au, eccentricity, &
      eccentric_anomaly_rad, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: semi_major_axis_au
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(4), vals(4), sds(4)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, semi_major_axis_au%value, eccentricity%value, &
      eccentric_anomaly_rad%value]
    sds = [mass_msun%std_dev, semi_major_axis_au%std_dev, eccentricity%std_dev, &
      eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_relativistic_redshift_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_relativistic_redshift_u(b, cmeas(mass_msun), cmeas(semi_major_axis_au), &
      cmeas(eccentricity), cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_relativistic_redshift_m

  function orbit_roemer_delay_s_r(semi_major_axis_au, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: semi_major_axis_au
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: inclination_rad
    real(dp), intent(in) :: pericentre_rad
    real(dp), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_roemer_delay_s_with(b, semi_major_axis_au, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_roemer_delay_s_r

  function orbit_roemer_delay_s_propagate(values, std_devs, correlation, gradient, settings, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(5), std_devs(5)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(5)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(25)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 5 .or. size(correlation, 2) /= 5) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 5 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [25])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_roemer_delay_s_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_roemer_delay_s_propagate

  function orbit_roemer_delay_s_m(semi_major_axis_au, eccentricity, inclination_rad, &
      pericentre_rad, eccentric_anomaly_rad, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: semi_major_axis_au
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: inclination_rad
    type(measured), intent(in) :: pericentre_rad
    type(measured), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(5), vals(5), sds(5)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [semi_major_axis_au%value, eccentricity%value, inclination_rad%value, &
      pericentre_rad%value, eccentric_anomaly_rad%value]
    sds = [semi_major_axis_au%std_dev, eccentricity%std_dev, inclination_rad%std_dev, &
      pericentre_rad%std_dev, eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_roemer_delay_s_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_roemer_delay_s_u(b, cmeas(semi_major_axis_au), cmeas(eccentricity), &
      cmeas(inclination_rad), cmeas(pericentre_rad), cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_roemer_delay_s_m

  function orbit_schwarzschild_precession_rad_r(mass_msun, semi_major_axis_au, eccentricity, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: semi_major_axis_au
    real(dp), intent(in) :: eccentricity
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_schwarzschild_precession_rad_with(b, mass_msun, semi_major_axis_au, eccentricity, &
      out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_schwarzschild_precession_rad_r

  function orbit_schwarzschild_precession_rad_propagate(values, std_devs, correlation, gradient, &
      settings, stat, errmsg) result(res)
    real(dp), intent(in) :: values(3), std_devs(3)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(3)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(9)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 3 .or. size(correlation, 2) /= 3) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 3 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [9])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_schwarzschild_precession_rad_propagate(b, values, std_devs, pc, gradient, cu, &
      det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_schwarzschild_precession_rad_propagate

  function orbit_schwarzschild_precession_rad_m(mass_msun, semi_major_axis_au, eccentricity, &
      settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: semi_major_axis_au
    type(measured), intent(in) :: eccentricity
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(3), vals(3), sds(3)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, semi_major_axis_au%value, eccentricity%value]
    sds = [mass_msun%std_dev, semi_major_axis_au%std_dev, eccentricity%std_dev]
    if (present(correlation)) then
      res = orbit_schwarzschild_precession_rad_propagate(vals, sds, correlation, grad, &
      settings=settings, stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_schwarzschild_precession_rad_u(b, cmeas(mass_msun), cmeas(semi_major_axis_au), &
      cmeas(eccentricity), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_schwarzschild_precession_rad_m

  function orbit_shapiro_delay_s_r(mass_msun, eccentricity, inclination_rad, pericentre_rad, &
      eccentric_anomaly_rad, settings, stat, errmsg) result(res)
    real(dp), intent(in) :: mass_msun
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: inclination_rad
    real(dp), intent(in) :: pericentre_rad
    real(dp), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    res = nan_value()
    out = nan_value()
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_shapiro_delay_s_with(b, mass_msun, eccentricity, inclination_rad, pericentre_rad, &
      eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_shapiro_delay_s_r

  function orbit_shapiro_delay_s_propagate(values, std_devs, correlation, gradient, settings, &
      stat, errmsg) result(res)
    real(dp), intent(in) :: values(5), std_devs(5)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(5)
    type(settings_t), intent(in), optional, target :: settings
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(25)
    type(c_ptr) :: pc
    integer(c_int64_t), pointer :: b(:)
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 5 .or. size(correlation, 2) /= 5) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 5 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [25])
      pc = c_loc(flat)
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_shapiro_delay_s_propagate(b, values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_shapiro_delay_s_propagate

  function orbit_shapiro_delay_s_m(mass_msun, eccentricity, inclination_rad, pericentre_rad, &
      eccentric_anomaly_rad, settings, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: mass_msun
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: inclination_rad
    type(measured), intent(in) :: pericentre_rad
    type(measured), intent(in) :: eccentric_anomaly_rad
    type(settings_t), intent(in), optional, target :: settings
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(5), vals(5), sds(5)
    integer(c_int64_t), pointer :: b(:)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [mass_msun%value, eccentricity%value, inclination_rad%value, pericentre_rad%value, &
      eccentric_anomaly_rad%value]
    sds = [mass_msun%std_dev, eccentricity%std_dev, inclination_rad%std_dev, &
      pericentre_rad%std_dev, eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_shapiro_delay_s_propagate(vals, sds, correlation, grad, settings=settings, &
      stat=stat, errmsg=errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_orbit_shapiro_delay_s_u(b, cmeas(mass_msun), cmeas(eccentricity), &
      cmeas(inclination_rad), cmeas(pericentre_rad), cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_shapiro_delay_s_m

  function orbit_sky_offset_east_arcsec_r(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, stat, errmsg) result(res)
    real(dp), intent(in) :: semi_major_axis_arcsec
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: inclination_rad
    real(dp), intent(in) :: node_rad
    real(dp), intent(in) :: pericentre_rad
    real(dp), intent(in) :: eccentric_anomaly_rad
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_sky_offset_east_arcsec_r

  function orbit_sky_offset_east_arcsec_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(6), std_devs(6)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(6)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(36)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 6 .or. size(correlation, 2) /= 6) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 6 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [36])
      pc = c_loc(flat)
    end if
    st = c_orbit_sky_offset_east_arcsec_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_sky_offset_east_arcsec_propagate

  function orbit_sky_offset_east_arcsec_m(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: semi_major_axis_arcsec
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: inclination_rad
    type(measured), intent(in) :: node_rad
    type(measured), intent(in) :: pericentre_rad
    type(measured), intent(in) :: eccentric_anomaly_rad
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(6), vals(6), sds(6)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [semi_major_axis_arcsec%value, eccentricity%value, inclination_rad%value, &
      node_rad%value, pericentre_rad%value, eccentric_anomaly_rad%value]
    sds = [semi_major_axis_arcsec%std_dev, eccentricity%std_dev, inclination_rad%std_dev, &
      node_rad%std_dev, pericentre_rad%std_dev, eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_sky_offset_east_arcsec_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_orbit_sky_offset_east_arcsec_u(cmeas(semi_major_axis_arcsec), cmeas(eccentricity), &
      cmeas(inclination_rad), cmeas(node_rad), cmeas(pericentre_rad), &
      cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_sky_offset_east_arcsec_m

  function orbit_sky_offset_north_arcsec_r(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, stat, errmsg) result(res)
    real(dp), intent(in) :: semi_major_axis_arcsec
    real(dp), intent(in) :: eccentricity
    real(dp), intent(in) :: inclination_rad
    real(dp), intent(in) :: node_rad
    real(dp), intent(in) :: pericentre_rad
    real(dp), intent(in) :: eccentric_anomaly_rad
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_sky_offset_north_arcsec_r

  function orbit_sky_offset_north_arcsec_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(6), std_devs(6)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(6)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(36)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 6 .or. size(correlation, 2) /= 6) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 6 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [36])
      pc = c_loc(flat)
    end if
    st = c_orbit_sky_offset_north_arcsec_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_sky_offset_north_arcsec_propagate

  function orbit_sky_offset_north_arcsec_m(semi_major_axis_arcsec, eccentricity, inclination_rad, &
      node_rad, pericentre_rad, eccentric_anomaly_rad, correlation, stat, errmsg) result(res)
    type(measured), intent(in) :: semi_major_axis_arcsec
    type(measured), intent(in) :: eccentricity
    type(measured), intent(in) :: inclination_rad
    type(measured), intent(in) :: node_rad
    type(measured), intent(in) :: pericentre_rad
    type(measured), intent(in) :: eccentric_anomaly_rad
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(6), vals(6), sds(6)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [semi_major_axis_arcsec%value, eccentricity%value, inclination_rad%value, &
      node_rad%value, pericentre_rad%value, eccentric_anomaly_rad%value]
    sds = [semi_major_axis_arcsec%std_dev, eccentricity%std_dev, inclination_rad%std_dev, &
      node_rad%std_dev, pericentre_rad%std_dev, eccentric_anomaly_rad%std_dev]
    if (present(correlation)) then
      res = orbit_sky_offset_north_arcsec_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_orbit_sky_offset_north_arcsec_u(cmeas(semi_major_axis_arcsec), cmeas(eccentricity), &
      cmeas(inclination_rad), cmeas(node_rad), cmeas(pericentre_rad), &
      cmeas(eccentric_anomaly_rad), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_sky_offset_north_arcsec_m

  function orbit_true_anomaly_rad_r(eccentric_anomaly_rad, eccentricity, stat, errmsg) result(res)
    real(dp), intent(in) :: eccentric_anomaly_rad
    real(dp), intent(in) :: eccentricity
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    real(dp) :: res
    real(c_double) :: out
    type(c_detail) :: det
    integer(c_int32_t) :: st
    res = nan_value()
    out = nan_value()
    st = c_orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = out
  end function orbit_true_anomaly_rad_r

  function orbit_true_anomaly_rad_propagate(values, std_devs, correlation, gradient, stat, &
      errmsg) result(res)
    real(dp), intent(in) :: values(2), std_devs(2)
    real(dp), intent(in), optional, target :: correlation(:,:)
    real(dp), intent(out) :: gradient(2)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(c_double), target :: flat(4)
    type(c_ptr) :: pc
    gradient = nan_value()
    res%value = nan_value()
    res%std_dev = nan_value()
    pc = c_null_ptr
    if (present(correlation)) then
      if (size(correlation, 1) /= 2 .or. size(correlation, 2) /= 2) then
        call fail_text(rmb_uncertain_bad_correlation, "correlation", &
          "must be a square matrix with 2 rows", stat, errmsg)
        return
      end if
      flat = reshape(correlation, [4])
      pc = c_loc(flat)
    end if
    st = c_orbit_true_anomaly_rad_propagate(values, std_devs, pc, gradient, cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_true_anomaly_rad_propagate

  function orbit_true_anomaly_rad_m(eccentric_anomaly_rad, eccentricity, correlation, stat, &
      errmsg) result(res)
    type(measured), intent(in) :: eccentric_anomaly_rad
    type(measured), intent(in) :: eccentricity
    real(dp), intent(in), optional :: correlation(:,:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(uncertain) :: res
    type(c_uncertain) :: cu
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: grad(2), vals(2), sds(2)
    res%value = nan_value()
    res%std_dev = nan_value()
    vals = [eccentric_anomaly_rad%value, eccentricity%value]
    sds = [eccentric_anomaly_rad%std_dev, eccentricity%std_dev]
    if (present(correlation)) then
      res = orbit_true_anomaly_rad_propagate(vals, sds, correlation, grad, stat=stat, &
      errmsg=errmsg)
      return
    end if
    st = c_orbit_true_anomaly_rad_u(cmeas(eccentric_anomaly_rad), cmeas(eccentricity), cu, det)
    call report(st, det, stat, errmsg)
    if (st == 0) res = to_uncertain(cu)
  end function orbit_true_anomaly_rad_m

  subroutine batch_horizon_radius_rg(spin, out, stat, errmsg)
    real(dp), intent(in) :: spin(:)
    real(dp), intent(inout) :: out(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(out) /= size(spin)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    st = c_batch_horizon_radius_rg(spin, size(spin, kind=c_size_t), out, size(out, kind=c_size_t), &
      det)
    call report(st, det, stat, errmsg)
  end subroutine batch_horizon_radius_rg

  subroutine batch_isco_radius_rg(spin, out, stat, errmsg)
    real(dp), intent(in) :: spin(:)
    real(dp), intent(inout) :: out(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(out) /= size(spin)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    st = c_batch_isco_radius_rg(spin, size(spin, kind=c_size_t), out, size(out, kind=c_size_t), &
      det)
    call report(st, det, stat, errmsg)
  end subroutine batch_isco_radius_rg

  subroutine batch_photon_orbit_radius_rg(spin, out, stat, errmsg)
    real(dp), intent(in) :: spin(:)
    real(dp), intent(inout) :: out(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(out) /= size(spin)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    st = c_batch_photon_orbit_radius_rg(spin, size(spin, kind=c_size_t), out, &
      size(out, kind=c_size_t), det)
    call report(st, det, stat, errmsg)
  end subroutine batch_photon_orbit_radius_rg

  subroutine batch_isco_efficiency(spin, out, stat, errmsg)
    real(dp), intent(in) :: spin(:)
    real(dp), intent(inout) :: out(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(out) /= size(spin)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    st = c_batch_isco_efficiency(spin, size(spin, kind=c_size_t), out, size(out, kind=c_size_t), &
      det)
    call report(st, det, stat, errmsg)
  end subroutine batch_isco_efficiency

  subroutine batch_orbital_frequency_hz_with(mass_msun, spin, radius_rg, out, settings, stat, &
      errmsg)
    real(dp), intent(in) :: mass_msun(:)
    real(dp), intent(in) :: spin(:)
    real(dp), intent(in) :: radius_rg(:)
    real(dp), intent(inout) :: out(:)
    type(settings_t), intent(in), optional, target :: settings
    integer(c_int64_t), pointer :: b(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(spin) /= size(mass_msun) .or. &
      size(radius_rg) /= size(mass_msun) .or. &
      size(out) /= size(mass_msun)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_batch_orbital_frequency_hz_with(b, mass_msun, spin, radius_rg, &
      size(mass_msun, kind=c_size_t), out, size(out, kind=c_size_t), det)
    call report(st, det, stat, errmsg)
  end subroutine batch_orbital_frequency_hz_with

  subroutine batch_gw_frequency_hz_with(orbital_period_yr, redshift, out, settings, stat, errmsg)
    real(dp), intent(in) :: orbital_period_yr(:)
    real(dp), intent(in) :: redshift(:)
    real(dp), intent(inout) :: out(:)
    type(settings_t), intent(in), optional, target :: settings
    integer(c_int64_t), pointer :: b(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(redshift) /= size(orbital_period_yr) .or. &
      size(out) /= size(orbital_period_yr)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_batch_gw_frequency_hz_with(b, orbital_period_yr, redshift, &
      size(orbital_period_yr, kind=c_size_t), out, size(out, kind=c_size_t), det)
    call report(st, det, stat, errmsg)
  end subroutine batch_gw_frequency_hz_with

  subroutine batch_strain_amplitude_face_on_with(chirp_mass_msun, gw_frequency_hz, distance_mpc, &
      out, settings, stat, errmsg)
    real(dp), intent(in) :: chirp_mass_msun(:)
    real(dp), intent(in) :: gw_frequency_hz(:)
    real(dp), intent(in) :: distance_mpc(:)
    real(dp), intent(inout) :: out(:)
    type(settings_t), intent(in), optional, target :: settings
    integer(c_int64_t), pointer :: b(:)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if ( &
      size(gw_frequency_hz) /= size(chirp_mass_msun) .or. &
      size(distance_mpc) /= size(chirp_mass_msun) .or. &
      size(out) /= size(chirp_mass_msun)) then
      call fail_text(rmb_bad_argument, "length", &
        "all input and output arrays must have the same length", stat, errmsg)
      return
    end if
    b => pick(settings, stat, errmsg)
    if (.not. associated(b)) return
    st = c_batch_strain_amplitude_face_on_with(b, chirp_mass_msun, gw_frequency_hz, distance_mpc, &
      size(chirp_mass_msun, kind=c_size_t), out, size(out, kind=c_size_t), det)
    call report(st, det, stat, errmsg)
  end subroutine batch_strain_amplitude_face_on_with

end module rmb_functions
