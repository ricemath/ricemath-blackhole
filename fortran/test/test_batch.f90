! Given generated reference rows, batch calls replay them and preserve scalar error and settings behavior.
program test_batch
  use, intrinsic :: ieee_arithmetic, only: ieee_is_nan
  use ricemath_blackhole
  use rmb_testutil
  implicit none
  character(len=*), parameter :: names(*) = [character(len=40) :: &
    "horizon_radius_rg", "isco_radius_rg", "photon_orbit_radius_rg", "isco_efficiency", &
    "orbital_frequency_hz", "gw_frequency_hz", "strain_amplitude_face_on"]
  integer, parameter :: arities(*) = [1, 1, 1, 1, 3, 2, 3]
  real(dp) :: x(3, 512), want(512), got(512), storage(1024), scalar, saved, relative_error
  type(settings_t) :: s, unset_settings
  type(measured) :: light
  character(len=:), allocatable :: text, lines(:), stem
  character(len=300) :: cells(24), errmsg, scalar_errmsg
  integer :: f, n, nl, i, j, nc, col, st, scalar_status
  logical :: ok

  do f = 1, size(names)
    stem = "kerr"
    col = 5
    if (f >= 6) then
      stem = "binary"
      col = 6
    end if
    text = slurp(repo_root() // "/tests/data/" // stem // ".tsv")
    call split_lines(text, lines, nl)
    n = 0
    do i = 2, nl
      call split_tabs(lines(i), cells, nc)
      if (trim(cells(1)) /= trim(names(f))) cycle
      n = n + 1
      call check(n <= size(want), "reference buffer capacity")
      if (n > size(want)) exit
      do j = 1, arities(f)
        x(j, n) = parse_real(cells(j + 1), ok)
        call check(ok, "reference input parses")
      end do
      want(n) = parse_real(cells(col), ok)
      call check(ok, "reference result parses")
    end do
    call check(n > 1, trim(names(f)) // ": multiple reference rows")
    if (n <= 1 .or. n > size(want)) cycle

    ! When all generated rows are batched, every result agrees with the oracle.
    call invoke(f, x(:, :n), got(:n), st, errmsg)
    call check(st == 0 .and. len_trim(errmsg) == 0, trim(names(f)) // ": replay status: " // trim(errmsg))
    relative_error = maxval(abs(got(:n) - want(:n)) / max(abs(want(:n)), tiny(1.0_dp)))
    call check(relative_error <= 1.0d-12, trim(names(f)) // ": reference replay")
    print '(a,a,a,i0,a,es12.5)', 'batch replay: ', trim(names(f)), ' rows=', n, ' max relative error=', relative_error
    do i = 1, n
      call invoke_scalar(f, x(:, i), scalar, st, errmsg)
      call check(st == 0 .and. abs(got(i) - scalar) <= 0, "default batch matches scalar value")
    end do

    ! Strided inputs and outputs must copy back only the selected output elements.
    storage = 0
    call invoke(f, x(:, :n), storage(1:2*n:2), st, errmsg)
    call check(st == 0, "strided output status")
    call check(all(abs(storage(1:2*n:2) - got(:n)) <= 0), "strided output values")
    call check(all(abs(storage(2:2*n:2)) <= 0), "strided output guard elements")

    ! Empty arrays succeed; every shape error leaves caller outputs unchanged.
    call invoke(f, x(:, :0), got(:0), st, errmsg)
    call check(st == 0, "empty batch succeeds")
    got(:n) = want(:n)
    call invoke(f, x(:, :n), got(:n-1), st, errmsg)
    call check(st == rmb_bad_argument .and. index(errmsg, "length") > 0, "output length error")
    call check(all(abs(got(:n) - want(:n)) <= 0), "output unchanged after output length error")
    do j = 2, arities(f)
      call invoke(f, x(:, :n), got(:n), st, errmsg, short_input=j)
      call check(st == rmb_bad_argument .and. index(errmsg, "length") > 0, "input length error")
      call check(all(abs(got(:n) - want(:n)) <= 0), "output unchanged after input length error")
    end do

    ! One invalid element gives NaN and an error, while the other elements are still evaluated.
    saved = x(1, 2)
    x(1, 2) = nan_value()
    call invoke_scalar(f, x(:, 2), scalar, scalar_status, scalar_errmsg)
    call invoke(f, x(:, :n), got(:n), st, errmsg)
    call check(st /= 0 .and. st == scalar_status .and. errmsg == scalar_errmsg, "invalid element matches scalar")
    call check(ieee_is_nan(got(2)), "invalid element becomes NaN")
    call check(abs(got(1) - want(1)) <= 1.0d-6 * abs(want(1)) + 1.0d-12, "valid element before error")
    if (n > 2) call check(all(abs(got(3:n) - want(3:n)) <= 1.0d-6 * abs(want(3:n)) + 1.0d-12), &
                         "valid elements after error")
    x(1, 2) = saved

    if (f < 5) cycle
    ! Explicit and package settings both follow the scalar call with a changed constant.
    s = settings_defaults()
    light = settings_get(s, "constants.speed_of_light")
    call settings_set(s, "constants.speed_of_light", light%value * 2)
    call invoke(f, x(:, :n), got(:n), st, errmsg, settings=s)
    call check(st == 0, "explicit settings status")
    do i = 1, n
      call invoke_scalar(f, x(:, i), scalar, st, errmsg, settings=s)
      call check(st == 0 .and. abs(got(i) - scalar) <= 0, "explicit settings match scalar value")
    end do
    want(:n) = got(:n)
    call set_default_settings(s)
    call invoke(f, x(:, :n), got(:n), st, errmsg)
    call check(st == 0 .and. all(abs(got(:n) - want(:n)) <= 0), "package settings match explicit settings")
    s = settings_defaults()
    call set_default_settings(s)
    call invoke(f, x(:, :n), got(:n), st, errmsg, settings=unset_settings)
    call check(st == rmb_bad_argument .and. index(errmsg, "settings") > 0, "uninitialized settings rejected")
    call check(all(abs(got(:n) - want(:n)) <= 0), "settings error leaves output unchanged")
  end do
  call finish("test_batch")

contains

  subroutine invoke_scalar(f, x, out, stat, errmsg, settings)
    integer, intent(in) :: f
    real(dp), intent(in) :: x(:)
    real(dp), intent(out) :: out
    integer, intent(out) :: stat
    character(len=*), intent(out) :: errmsg
    type(settings_t), intent(in), optional :: settings
    select case (f)
    case (1)
      out = kerr_horizon_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case (2)
      out = kerr_isco_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case (3)
      out = kerr_photon_orbit_radius_rg(x(1), stat=stat, errmsg=errmsg)
    case (4)
      out = kerr_isco_efficiency(x(1), stat=stat, errmsg=errmsg)
    case (5)
      out = kerr_orbital_frequency_hz(x(1), x(2), x(3), settings=settings, stat=stat, errmsg=errmsg)
    case (6)
      out = gw_gw_frequency_hz(x(1), x(2), settings=settings, stat=stat, errmsg=errmsg)
    case (7)
      out = gw_strain_amplitude_face_on(x(1), x(2), x(3), settings=settings, stat=stat, errmsg=errmsg)
    end select
  end subroutine invoke_scalar

  subroutine invoke(f, x, out, stat, errmsg, settings, short_input)
    integer, intent(in) :: f
    real(dp), intent(in) :: x(:,:)
    real(dp), intent(inout) :: out(:)
    integer, intent(out) :: stat
    character(len=*), intent(out) :: errmsg
    type(settings_t), intent(in), optional :: settings
    integer, intent(in), optional :: short_input
    integer :: n(3)
    n = size(x, 2)
    if (present(short_input)) n(short_input) = n(short_input) - 1
    select case (f)
    case (1)
      call batch_horizon_radius_rg(x(1,:n(1)), out, stat=stat, errmsg=errmsg)
    case (2)
      call batch_isco_radius_rg(x(1,:n(1)), out, stat=stat, errmsg=errmsg)
    case (3)
      call batch_photon_orbit_radius_rg(x(1,:n(1)), out, stat=stat, errmsg=errmsg)
    case (4)
      call batch_isco_efficiency(x(1,:n(1)), out, stat=stat, errmsg=errmsg)
    case (5)
      call batch_orbital_frequency_hz_with(x(1,:n(1)), x(2,:n(2)), x(3,:n(3)), out, &
                                         settings=settings, stat=stat, errmsg=errmsg)
    case (6)
      call batch_gw_frequency_hz_with(x(1,:n(1)), x(2,:n(2)), out, settings=settings, stat=stat, errmsg=errmsg)
    case (7)
      call batch_strain_amplitude_face_on_with(x(1,:n(1)), x(2,:n(2)), x(3,:n(3)), out, &
                                             settings=settings, stat=stat, errmsg=errmsg)
    end select
  end subroutine invoke
end program test_batch
