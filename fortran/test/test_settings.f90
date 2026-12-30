! Settings and uncertain numbers: the cases of spec/config_cases.tsv, the settings calls, and the rules of
! spec/uncertainty.md (standard deviations, correlation, note).
program test_settings
  use, intrinsic :: ieee_arithmetic, only: ieee_is_nan
  use ricemath_blackhole
  use rmb_testutil
  implicit none
  character(len=:), allocatable :: text, lines(:), yaml
  character(len=2000) :: cells(8)
  character(len=300) :: errmsg
  type(settings_t) :: s, s2
  type(measured) :: m
  type(uncertain) :: u, v
  real(8) :: g(1), corr(1, 1), plain
  integer :: i, nlines, ncells, stat, n_ok, cases

  call config_cases()

  ! Settings calls: defaults, set, get, yaml, describe, set default.
  s = settings_defaults(stat, errmsg)
  call check(stat == 0, "defaults")
  call settings_set(s, "constants.speed_of_light", 3.0d8, 1.0d0, stat, errmsg)
  call check(stat == 0, "set " // errmsg)
  m = settings_get(s, "constants.speed_of_light", stat, errmsg)
  call check(abs(m%value - 3.0d8) < 1d-6 .and. abs(m%std_dev - 1.0d0) < 1d-12, "get gives what set wrote")
  call settings_set(s, "constants.no_such_key", 1.0d0, stat=stat, errmsg=errmsg)
  call check(stat == rmb_config_unknown_key .and. index(errmsg, "UnknownKey") == 1, "unknown key: " // errmsg)
  yaml = settings_yaml(s, stat, errmsg)
  call check(stat == 0 .and. index(yaml, "speed_of_light") > 0, "yaml names the key")
  s2 = settings_defaults()
  call settings_apply_yaml(s2, yaml, n_ok, stat=stat, errmsg=errmsg)
  call check(stat == 0, "the yaml of settings reads back: " // errmsg)
  m = settings_get(s2, "constants.speed_of_light")
  call check(abs(m%value - 3.0d8) < 1d-6, "the value comes back")
  call check(settings_fingerprint(s) /= settings_fingerprint(settings_defaults()), "the fingerprint changes")
  call check(len(describe_settings(s)) > 100, "describe gives text")
  call settings_validate(s, stat, errmsg)
  call check(stat == 0, "validate")

  ! The settings change the result; set_default_settings changes the settings of the package.
  plain = kerr_gravitational_radius(1.0d0, s)
  call check(abs(plain - kerr_gravitational_radius(1.0d0, settings_defaults())) > 1d-9 * plain, "settings change the result")
  s2 = settings_defaults()
  call set_default_settings(s2, stat, errmsg)
  call check(stat == 0, "set default")
  m = settings_get(settings_package(), "constants.speed_of_light")
  call check(abs(m%value - 299792458.0d0) < 1d-6, "package settings")

  ! Uncertain numbers.
  m = measured(0.5d0, 0.01d0)
  u = kerr_isco_radius_rg(m, stat=stat, errmsg=errmsg)
  call check(stat == 0 .and. u%std_dev > 0, "an uncertain call gives a standard deviation")
  call check(abs(u%value - kerr_isco_radius_rg(0.5d0)) < 1d-12, "same value as the plain call")
  corr(1, 1) = 1.0d0
  v = kerr_isco_radius_rg_propagate([0.5d0], [0.01d0], corr, g, stat=stat, errmsg=errmsg)
  call check(stat == 0 .and. abs(v%std_dev - u%std_dev) <= 1d-12 * u%std_dev, "propagate gives the same deviation")
  call check(abs(abs(g(1)) * 0.01d0 - u%std_dev) <= 1d-12 * u%std_dev, "the gradient times the deviation")
  v = kerr_isco_radius_rg(m, correlation=reshape([1.0d0, 0.0d0, 0.0d0, 1.0d0], [2, 2]), stat=stat, errmsg=errmsg)
  call check(stat == rmb_uncertain_bad_correlation .and. index(errmsg, "(correlation)") > 0, "bad correlation: " // errmsg)
  u = kerr_isco_radius_rg(measured(0.5d0, -1.0d0), stat=stat, errmsg=errmsg)
  call check(stat == rmb_uncertain_bad_std_dev, "negative standard deviation: " // errmsg)
  u = kerr_isco_radius_rg(measured(2.0d0, 0.0d0), stat=stat, errmsg=errmsg)
  call check(stat /= 0 .and. ieee_is_nan(u%value), "an error leaves nan")
  call finish("test_settings")

contains

  ! \n, \r and \t in the text of the file stand for the control characters.
  function unescape(t) result(r)
    character(len=*), intent(in) :: t
    character(len=:), allocatable :: r
    integer :: k
    r = ""
    k = 1
    do while (k <= len_trim(t))
      if (t(k:k) == "\" .and. k < len_trim(t)) then
        select case (t(k + 1:k + 1))
        case ("n"); r = r // achar(10)
        case ("r"); r = r // achar(13)
        case ("t"); r = r // achar(9)
        case default; r = r // t(k:k + 1)
        end select
        k = k + 2
      else
        r = r // t(k:k)
        k = k + 1
      end if
    end do
  end function unescape

  subroutine config_cases()
    integer :: applied, line, want_n, want_line, semi, eq, sp, st2
    character(len=2000) :: expect
    character(len=300) :: kind_name
    type(settings_t) :: c
    type(measured) :: got
    real(8) :: wv, ws
    logical :: ok
    character(len=:), allocatable :: rest, one
    text = slurp(repo_root() // "/spec/config_cases.tsv")
    call split_lines(text, lines, nlines)
    cases = 0
    do i = 1, nlines
      if (lines(i)(1:1) == "#" .or. len_trim(lines(i)) == 0) cycle
      call split_tabs(lines(i), cells, ncells)
      cases = cases + 1
      c = settings_defaults()
      expect = cells(4)
      if (cells(2) == "yaml") then
        call settings_apply_yaml(c, unescape(cells(3)), applied, line, stat, errmsg)
      else
        call settings_apply_env_text(c, unescape(cells(3)), applied, line, stat, errmsg)
      end if
      if (expect(1:2) == "ok") then
        read (expect(4:), *) want_n
        call check(stat == 0 .and. applied == want_n, trim(cells(1)) // ": applied " // trim(errmsg))
      else
        sp = index(expect(7:), " ")
        kind_name = expect(7:6 + sp - 1)
        read (expect(7 + sp:), *) want_line
        call check(stat /= 0 .and. index(errmsg, trim(kind_name)) == 1, trim(cells(1)) // ": error kind " // trim(errmsg))
        call check(line == want_line, trim(cells(1)) // ": error line")
      end if
      rest = trim(cells(5))
      do while (len(rest) > 0)
        semi = index(rest, ";")
        if (semi == 0) semi = len(rest) + 1
        one = rest(1:semi - 1)
        eq = index(one, "=")
        sp = index(one(eq + 1:), " ") + eq
        wv = parse_real(one(eq + 1:sp - 1), ok)
        ws = parse_real(one(sp + 1:), ok)
        got = settings_get(c, one(1:eq - 1), st2)
        call check(st2 == 0 .and. abs(got%value - wv) <= 1d-12 * abs(wv) .and. abs(got%std_dev - ws) <= 1d-12 * abs(ws), &
                   trim(cells(1)) // ": " // one)
        if (semi > len(rest)) exit
        rest = rest(semi + 1:)
      end do
    end do
    call check(cases >= 40, "the cases were read")
  end subroutine config_cases

end program test_settings
