! The variables RICEMATH_BLACKHOLE_*: with RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3e8 in the environment
! (the gate sets it), the settings of the package and settings_from_env have this value; else the default.
program test_env
  use ricemath_blackhole
  use rmb_testutil
  implicit none
  character(len=64) :: v
  integer :: n, st, stat
  character(len=200) :: errmsg
  type(settings_t) :: s
  type(measured) :: m
  real(8) :: want
  call get_environment_variable("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", v, length=n, status=st)
  want = 299792458.0d0
  if (st == 0 .and. n > 0) want = 3.0d8
  s = settings_from_env(stat, errmsg)
  call check(stat == 0, "from env: " // errmsg)
  m = settings_get(s, "constants.speed_of_light")
  call check(abs(m%value - want) < 1d-6, "settings_from_env value")
  m = settings_get(settings_package(), "constants.speed_of_light")
  call check(abs(m%value - want) < 1d-6, "package settings value")
  call check(abs(kerr_gravitational_radius(1.0d0) - kerr_gravitational_radius(1.0d0, s)) < 1d-12, "call uses the package")
  call finish("test_env")
end program test_env
