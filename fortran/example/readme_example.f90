program readme_example
  use ricemath_blackhole
  implicit none
  type(settings_t) :: s
  type(uncertain) :: r
  real(dp) :: lum
  integer :: stat
  character(len=120) :: errmsg

  ! A plain call: the radius of the innermost stable circular orbit of a black hole with spin 0.5.
  print "(a,f10.6)", "isco radius (r_g): ", kerr_isco_radius_rg(0.5_dp)

  ! A call with an uncertainty: the spin is 0.5 with a standard deviation of 0.01.
  r = kerr_isco_radius_rg(measured(0.5_dp, 0.01_dp))
  print "(a,f10.6,a,f10.6)", "isco radius (r_g): ", r%value, " +- ", r%std_dev

  ! A call with a settings value: another speed of light, for the example only.
  s = settings_defaults()
  call settings_set(s, "constants.speed_of_light", 3.0e8_dp)
  lum = accretion_eddington_luminosity_erg_s(1.0e8_dp, settings=s)
  print "(a,es12.5)", "eddington luminosity (erg/s): ", lum

  ! An error: the spin must lie between -1 and 1.
  r = kerr_isco_radius_rg(measured(2.0_dp, 0.0_dp), stat=stat, errmsg=errmsg)
  print "(a,i0)", "stat: ", stat
  print "(a)", trim(errmsg)
end program readme_example
