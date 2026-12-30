! Shared types, error handling and settings of the Fortran package. The calls of the C library are here.
! The C library parses all text; this module opens files and reads the environment.
module rmb_core
  use, intrinsic :: iso_c_binding
  use, intrinsic :: ieee_arithmetic, only: ieee_value, ieee_quiet_nan
  use rmb_kinds
  implicit none
  private

  integer, parameter, public :: dp = c_double

  type, public :: measured
    real(dp) :: value = 0.0_dp
    real(dp) :: std_dev = 0.0_dp
  end type measured

  type, public :: uncertain
    real(dp) :: value = 0.0_dp
    real(dp) :: std_dev = 0.0_dp
    integer :: warning_kind = 0
    character(len=:), allocatable :: warning_input
  end type uncertain

  type, public :: settings_t
    integer(c_int64_t), allocatable :: block(:)
  end type settings_t

  type, bind(c), public :: c_measured
    real(c_double) :: value
    real(c_double) :: std_dev
  end type c_measured

  type, bind(c), public :: c_uncertain
    real(c_double) :: value
    real(c_double) :: std_dev
    integer(c_int32_t) :: warning_kind
    type(c_ptr) :: warning_input
    integer(c_size_t) :: warning_input_len
  end type c_uncertain

  type, bind(c), public :: c_detail
    integer(c_int32_t) :: kind
    type(c_ptr) :: argument
    integer(c_size_t) :: argument_len
    type(c_ptr) :: reason
    integer(c_size_t) :: reason_len
    integer(c_int32_t) :: line
    integer(c_int32_t) :: first
    integer(c_int32_t) :: last
  end type c_detail

  type, bind(c) :: c_info
    type(c_ptr) :: key
    integer(c_size_t) :: key_len
    type(c_ptr) :: unit
    integer(c_size_t) :: unit_len
    type(c_ptr) :: citation
    integer(c_size_t) :: citation_len
    type(c_ptr) :: locator
    integer(c_size_t) :: locator_len
    type(c_ptr) :: text
    integer(c_size_t) :: text_len
    integer(c_int32_t) :: exact
  end type c_info

  interface
    function c_settings_size(out) bind(c, name="rm_blackhole_settings_size") result(st)
      import :: c_size_t, c_int32_t
      integer(c_size_t), intent(inout) :: out
      integer(c_int32_t) :: st
    end function c_settings_size
    function c_settings_align(out) bind(c, name="rm_blackhole_settings_align") result(st)
      import :: c_size_t, c_int32_t
      integer(c_size_t), intent(inout) :: out
      integer(c_int32_t) :: st
    end function c_settings_align
    function c_settings_default(s, detail) bind(c, name="rm_blackhole_settings_default") result(st)
      import :: c_int64_t, c_int32_t, c_detail
      integer(c_int64_t), intent(inout) :: s(*)
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_default
    function c_settings_get(s, key, key_len, out, detail) bind(c, name="rm_blackhole_settings_get") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t, c_measured
      integer(c_int64_t), intent(in) :: s(*)
      character(kind=c_char), intent(in) :: key(*)
      integer(c_size_t), value :: key_len
      type(c_measured), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_get
    function c_settings_set(s, key, key_len, value, std_dev, detail) bind(c, name="rm_blackhole_settings_set") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t, c_double
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: key(*)
      integer(c_size_t), value :: key_len
      real(c_double), value :: value, std_dev
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_set
    function c_settings_set_fraction(s, key, key_len, num, den, detail) &
        bind(c, name="rm_blackhole_settings_set_fraction") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: key(*)
      integer(c_size_t), value :: key_len
      integer(c_int64_t), value :: num, den
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_set_fraction
    function c_settings_set_named(s, key, key_len, set_key, set_key_len, detail) &
        bind(c, name="rm_blackhole_settings_set_named") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: key(*), set_key(*)
      integer(c_size_t), value :: key_len, set_key_len
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_set_named
    function c_settings_apply_yaml(s, text, text_len, applied, detail) &
        bind(c, name="rm_blackhole_settings_apply_yaml") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: text(*)
      integer(c_size_t), value :: text_len
      integer(c_size_t), intent(inout) :: applied
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_apply_yaml
    function c_settings_apply_env_text(s, text, text_len, applied, detail) &
        bind(c, name="rm_blackhole_settings_apply_env_text") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: text(*)
      integer(c_size_t), value :: text_len
      integer(c_size_t), intent(inout) :: applied
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_apply_env_text
    function c_settings_apply_env_var(s, name, name_len, value, value_len, used, detail) &
        bind(c, name="rm_blackhole_settings_apply_env_var") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(inout) :: s(*)
      character(kind=c_char), intent(in) :: name(*), value(*)
      integer(c_size_t), value :: name_len, value_len
      integer(c_int32_t), intent(inout) :: used
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_apply_env_var
    function c_settings_yaml(s, buf, cap, needed, detail) bind(c, name="rm_blackhole_settings_yaml") result(st)
      import :: c_int64_t, c_int32_t, c_detail, c_char, c_size_t
      integer(c_int64_t), intent(in) :: s(*)
      character(kind=c_char), intent(inout) :: buf(*)
      integer(c_size_t), value :: cap
      integer(c_size_t), intent(inout) :: needed
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_yaml
    function c_settings_fingerprint(s, out, detail) bind(c, name="rm_blackhole_settings_fingerprint") result(st)
      import :: c_int64_t, c_int32_t, c_detail
      integer(c_int64_t), intent(in) :: s(*)
      integer(c_int64_t), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_fingerprint
    function c_settings_validate(s, detail) bind(c, name="rm_blackhole_settings_validate") result(st)
      import :: c_int64_t, c_int32_t, c_detail
      integer(c_int64_t), intent(in) :: s(*)
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_validate
    function c_settings_info_count(out) bind(c, name="rm_blackhole_settings_info_count") result(st)
      import :: c_size_t, c_int32_t
      integer(c_size_t), intent(inout) :: out
      integer(c_int32_t) :: st
    end function c_settings_info_count
    function c_settings_info(index, out, detail) bind(c, name="rm_blackhole_settings_info") result(st)
      import :: c_size_t, c_int32_t, c_detail, c_info
      integer(c_size_t), value :: index
      type(c_info), intent(inout) :: out
      type(c_detail), intent(inout) :: detail
      integer(c_int32_t) :: st
    end function c_settings_info
  end interface

  type(settings_t), save, target :: package_settings
  logical, save :: package_ready = .false.

  public :: nan_value, report, fail_text, pick, to_uncertain, cmeas
  public :: settings_defaults, settings_package, set_default_settings, settings_from_file, settings_from_env
  public :: settings_apply_yaml, settings_apply_env_text, settings_set, settings_set_fraction, settings_set_named
  public :: settings_get, settings_yaml, settings_validate, settings_fingerprint, describe_settings
  public :: error_kind_name

contains

  function nan_value() result(x)
    real(dp) :: x
    x = ieee_value(0.0_dp, ieee_quiet_nan)
  end function nan_value

  function error_kind_name(stat) result(name)
    integer, intent(in) :: stat
    character(len=:), allocatable :: name
    name = rmb_kind_name(stat)
  end function error_kind_name

  function cmeas(m) result(c)
    type(measured), intent(in) :: m
    type(c_measured) :: c
    c%value = m%value
    c%std_dev = m%std_dev
  end function cmeas

  function c_text(p, n) result(s)
    type(c_ptr), intent(in) :: p
    integer(c_size_t), intent(in) :: n
    character(len=:), allocatable :: s
    character(kind=c_char), pointer :: a(:)
    integer :: i
    if (.not. c_associated(p) .or. n == 0) then
      s = ""
      return
    end if
    call c_f_pointer(p, a, [int(n)])
    allocate (character(len=int(n)) :: s)
    do i = 1, int(n)
      s(i:i) = a(i)
    end do
  end function c_text

  function to_uncertain(c) result(u)
    type(c_uncertain), intent(in) :: c
    type(uncertain) :: u
    u%value = c%value
    u%std_dev = c%std_dev
    u%warning_kind = c%warning_kind
    u%warning_input = c_text(c%warning_input, c%warning_input_len)
  end function to_uncertain

  ! Success sets stat to 0. An error sets stat and errmsg; with no stat the program stops.
  subroutine report(st, det, stat, errmsg)
    integer(c_int32_t), intent(in) :: st
    type(c_detail), intent(in) :: det
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    if (st == 0) then
      if (present(stat)) stat = 0
      if (present(errmsg)) errmsg = ""
      return
    end if
    call fail_text(int(st), c_text(det%argument, det%argument_len), c_text(det%reason, det%reason_len), &
                   stat, errmsg, int(det%line))
  end subroutine report

  ! errmsg is "<Kind> (<argument>): <reason>", or "... at line N" for a text.
  subroutine fail_text(st, argument, reason, stat, errmsg, line)
    integer, intent(in) :: st
    character(len=*), intent(in) :: argument, reason
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer, intent(in), optional :: line
    character(len=:), allocatable :: msg
    character(len=16) :: num
    msg = rmb_kind_name(st)
    if (len(argument) > 0) msg = msg // " (" // argument // ")"
    msg = msg // ": " // reason
    if (present(line)) then
      if (line > 0) then
        write (num, "(i0)") line
        msg = msg // " at line " // trim(num)
      end if
    end if
    if (present(stat)) then
      stat = st
      if (present(errmsg)) errmsg = msg
    else
      error stop "ricemath_blackhole: " // msg
    end if
  end subroutine fail_text

  ! The block of the settings of the caller, or of the package. Null after an error.
  function pick(s, stat, errmsg) result(p)
    type(settings_t), intent(in), optional, target :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer(c_int64_t), pointer :: p(:)
    p => null()
    if (present(s)) then
      if (.not. allocated(s%block)) then
        call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
        return
      end if
      p => s%block
      return
    end if
    if (.not. package_ready) then
      call init_package(stat, errmsg)
      if (.not. package_ready) return
    end if
    p => package_settings%block
  end function pick

  subroutine new_block(s, stat, errmsg)
    type(settings_t), intent(out) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer(c_size_t) :: size_b, align_b
    type(c_detail) :: det
    integer(c_int32_t) :: st
    st = c_settings_size(size_b)
    if (st == 0) st = c_settings_align(align_b)
    if (st == 0 .and. align_b > 16) st = rmb_internal
    if (st /= 0) then
      call fail_text(int(st), "settings", "the settings block has a size that this package cannot hold", stat, errmsg)
      return
    end if
    allocate (s%block((size_b + 7) / 8))
    s%block = 0_c_int64_t
    st = c_settings_default(s%block, det)
    call report(st, det, stat, errmsg)
  end subroutine new_block

  function settings_defaults(stat, errmsg) result(s)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(settings_t) :: s
    call new_block(s, stat, errmsg)
  end function settings_defaults

  ! The defaults, then the file that RICEMATH_CONFIG names, then the variables RICEMATH_BLACKHOLE_*.
  subroutine init_package(stat, errmsg)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(settings_t) :: s
    character(len=4096) :: path
    integer :: n, stat2
    call new_block(s, stat, errmsg)
    if (.not. allocated(s%block)) return
    call get_environment_variable("RICEMATH_CONFIG", path, length=n, status=stat2)
    if (stat2 == 0 .and. n > 0) then
      call apply_file(s, path(1:n), stat, errmsg)
      if (present(stat)) then
        if (stat /= 0) return
      end if
    end if
    call apply_environment(s, stat, errmsg)
    if (present(stat)) then
      if (stat /= 0) return
    end if
    package_settings = s
    package_ready = .true.
  end subroutine init_package

  function read_file(path, ok) result(text)
    character(len=*), intent(in) :: path
    logical, intent(out) :: ok
    character(len=:), allocatable :: text
    integer :: unit, ios
    integer(8) :: n
    open (newunit=unit, file=path, access="stream", form="unformatted", status="old", action="read", iostat=ios)
    ok = ios == 0
    text = ""
    if (.not. ok) return
    inquire (unit=unit, size=n)
    allocate (character(len=n) :: text)
    read (unit, iostat=ios) text
    ok = ios == 0
    close (unit)
  end function read_file

  subroutine apply_file(s, path, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: path
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    character(len=:), allocatable :: text
    logical :: ok
    text = read_file(path, ok)
    if (.not. ok) then
      call fail_text(rmb_bad_argument, "path", "cannot read the file " // path, stat, errmsg)
      return
    end if
    call settings_apply_yaml(s, text, stat=stat, errmsg=errmsg)
  end subroutine apply_file

  ! The environment variables RICEMATH_BLACKHOLE_<KEY> (the key in capitals, "." as "__") and the same name with
  ! _SD. The names come from the list of keys of the C library, so a variable with an unknown key is not seen.
  ! Order: a set (no "__"), then the values, then the standard deviations.
  subroutine apply_environment(s, stat, errmsg)
    type(settings_t), intent(inout) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    character(len=*), parameter :: prefix = "RICEMATH_BLACKHOLE_"
    character(len=:), allocatable :: names(:), key, name, value, yaml, line, group
    integer :: pass, n, count, vlen, vstat, pos, eol, indent, colon
    logical :: has_value
    type(c_detail) :: det
    integer(c_int32_t) :: used, st
    logical :: is_sd, has_set
    if (present(stat)) stat = 0
    if (present(errmsg)) errmsg = ""
    yaml = settings_yaml(s)
    allocate (character(len=160) :: names(3 * (count_char(yaml, achar(10)) + 1)))
    count = 0
    group = ""
    pos = 1
    do while (pos <= len(yaml))
      eol = index(yaml(pos:), achar(10))
      if (eol == 0) then
        eol = len(yaml) - pos + 2
      end if
      line = yaml(pos:pos + eol - 2)
      pos = pos + eol
      indent = verify(line, " ") - 1
      colon = index(line, ":")
      if (colon == 0 .or. indent < 2) cycle
      key = trim(adjustl(line(1:colon - 1)))
      has_value = len_trim(line(colon + 1:)) > 0
      if (indent == 2) then
        if (.not. has_value) group = key
        if (has_value) group = ""
        if (has_value .or. .not. has_value) then
          count = count + 1
          names(count) = prefix // to_upper_text(key)
        end if
        if (has_value) then
          count = count + 1
          names(count) = prefix // to_upper_text(key) // "_SD"
        end if
      else if (len(group) > 0 .and. key /= "set") then
        count = count + 1
        names(count) = prefix // to_upper_text(group) // "__" // to_upper_text(key)
        count = count + 1
        names(count) = prefix // to_upper_text(group) // "__" // to_upper_text(key) // "_SD"
      end if
    end do
    do pass = 0, 3
      do n = 1, count
        name = trim(names(n))
        is_sd = len(name) > 3
        if (is_sd) is_sd = name(len(name) - 2:) == "_SD"
        has_set = index(name(len(prefix) + 1:), "__") > 0
        if (pass /= merge(2, 0, is_sd) + merge(1, 0, has_set)) cycle
        call get_environment_variable(name, length=vlen, status=vstat)
        if (vstat /= 0) cycle
        allocate (character(len=vlen) :: value)
        call get_environment_variable(name, value)
        st = c_settings_apply_env_var(s%block, name, int(len(name), c_size_t), value, int(vlen, c_size_t), used, det)
        deallocate (value)
        if (st /= 0) then
          call fail_text(int(st), name, c_text(det%reason, det%reason_len), stat, errmsg)
          return
        end if
      end do
    end do
  end subroutine apply_environment

  function count_char(text, c) result(n)
    character(len=*), intent(in) :: text
    character(len=1), intent(in) :: c
    integer :: n, i
    n = 0
    do i = 1, len(text)
      if (text(i:i) == c) n = n + 1
    end do
  end function count_char

  function to_upper(c) result(u)
    character(len=1), intent(in) :: c
    character(len=1) :: u
    u = c
    if (c >= "a" .and. c <= "z") u = achar(iachar(c) - 32)
  end function to_upper

  function to_upper_text(t) result(u)
    character(len=*), intent(in) :: t
    character(len=len(t)) :: u
    integer :: i
    do i = 1, len(t)
      u(i:i) = to_upper(t(i:i))
    end do
  end function to_upper_text

  function settings_package(stat, errmsg) result(s)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(settings_t) :: s
    integer(c_int64_t), pointer :: b(:)
    b => pick(stat=stat, errmsg=errmsg)
    if (.not. associated(b)) return
    s%block = b
    if (present(stat)) stat = 0
    if (present(errmsg)) errmsg = ""
  end function settings_package

  subroutine set_default_settings(s, stat, errmsg)
    type(settings_t), intent(in) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    package_settings = s
    package_ready = .true.
    if (present(stat)) stat = 0
    if (present(errmsg)) errmsg = ""
  end subroutine set_default_settings

  function settings_from_file(path, stat, errmsg) result(s)
    character(len=*), intent(in) :: path
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(settings_t) :: s
    call new_block(s, stat, errmsg)
    if (.not. allocated(s%block)) return
    call apply_file(s, path, stat, errmsg)
  end function settings_from_file

  function settings_from_env(stat, errmsg) result(s)
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(settings_t) :: s
    call new_block(s, stat, errmsg)
    if (.not. allocated(s%block)) return
    call apply_environment(s, stat, errmsg)
  end function settings_from_env

  subroutine settings_apply_yaml(s, text, applied, line, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: text
    integer, intent(out), optional :: applied, line
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer(c_size_t) :: n
    type(c_detail) :: det
    integer(c_int32_t) :: st
    n = 0
    det%line = 0
    if (present(applied)) applied = 0
    if (present(line)) line = 0
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_apply_yaml(s%block, text, int(len(text), c_size_t), n, det)
    if (present(applied)) applied = int(n)
    if (present(line)) line = int(det%line)
    call report(st, det, stat, errmsg)
  end subroutine settings_apply_yaml

  subroutine settings_apply_env_text(s, text, applied, line, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: text
    integer, intent(out), optional :: applied, line
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer(c_size_t) :: n
    type(c_detail) :: det
    integer(c_int32_t) :: st
    n = 0
    det%line = 0
    if (present(applied)) applied = 0
    if (present(line)) line = 0
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_apply_env_text(s%block, text, int(len(text), c_size_t), n, det)
    if (present(applied)) applied = int(n)
    if (present(line)) line = int(det%line)
    call report(st, det, stat, errmsg)
  end subroutine settings_apply_env_text

  subroutine settings_set(s, key, value, std_dev, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: key
    real(dp), intent(in) :: value
    real(dp), intent(in), optional :: std_dev
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    real(dp) :: sd
    sd = 0.0_dp
    if (present(std_dev)) sd = std_dev
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_set(s%block, key, int(len(key), c_size_t), value, sd, det)
    call report(st, det, stat, errmsg)
  end subroutine settings_set

  subroutine settings_set_fraction(s, key, num, den, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: key
    integer(8), intent(in) :: num, den
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_set_fraction(s%block, key, int(len(key), c_size_t), int(num, c_int64_t), int(den, c_int64_t), det)
    call report(st, det, stat, errmsg)
  end subroutine settings_set_fraction

  subroutine settings_set_named(s, key, set_key, stat, errmsg)
    type(settings_t), intent(inout) :: s
    character(len=*), intent(in) :: key, set_key
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_set_named(s%block, key, int(len(key), c_size_t), set_key, int(len(set_key), c_size_t), det)
    call report(st, det, stat, errmsg)
  end subroutine settings_set_named

  function settings_get(s, key, stat, errmsg) result(m)
    type(settings_t), intent(in) :: s
    character(len=*), intent(in) :: key
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(measured) :: m
    type(c_measured) :: c
    type(c_detail) :: det
    integer(c_int32_t) :: st
    m%value = nan_value()
    m%std_dev = nan_value()
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_get(s%block, key, int(len(key), c_size_t), c, det)
    call report(st, det, stat, errmsg)
    if (st == 0) then
      m%value = c%value
      m%std_dev = c%std_dev
    end if
  end function settings_get

  function settings_yaml(s, stat, errmsg) result(text)
    type(settings_t), intent(in) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    character(len=:), allocatable :: text
    character(kind=c_char), allocatable :: buf(:)
    integer(c_size_t) :: needed
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer :: i
    text = ""
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    allocate (buf(1))
    needed = 0
    st = c_settings_yaml(s%block, buf, 0_c_size_t, needed, det)
    if (st == rmb_buffer_too_small) then
      deallocate (buf)
      allocate (buf(needed + 1))
      st = c_settings_yaml(s%block, buf, needed + 1, needed, det)
    end if
    call report(st, det, stat, errmsg)
    if (st /= 0) return
    text = repeat(" ", int(needed))
    do i = 1, len(text)
      text(i:i) = buf(i)
    end do
  end function settings_yaml

  subroutine settings_validate(s, stat, errmsg)
    type(settings_t), intent(in) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    type(c_detail) :: det
    integer(c_int32_t) :: st
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_validate(s%block, det)
    call report(st, det, stat, errmsg)
  end subroutine settings_validate

  function settings_fingerprint(s, stat, errmsg) result(f)
    type(settings_t), intent(in) :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    integer(8) :: f
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t) :: out
    f = 0
    out = 0
    if (.not. allocated(s%block)) then
      call fail_text(rmb_bad_argument, "settings", "not set up: get one from settings_defaults()", stat, errmsg)
      return
    end if
    st = c_settings_fingerprint(s%block, out, det)
    call report(st, det, stat, errmsg)
    if (st == 0) f = out
  end function settings_fingerprint

  ! One line for each setting: key, value, standard deviation, unit, citation, locator and text, with tabs.
  function describe_settings(s, stat, errmsg) result(text)
    type(settings_t), intent(in), optional :: s
    integer, intent(out), optional :: stat
    character(len=*), intent(out), optional :: errmsg
    character(len=:), allocatable :: text
    integer(c_size_t) :: count, i
    type(c_info) :: info
    type(c_detail) :: det
    integer(c_int32_t) :: st
    integer(c_int64_t), pointer :: b(:)
    type(c_measured) :: c
    character(len=:), allocatable :: key
    character(len=64) :: nums
    character(len=1), parameter :: tab = achar(9), lf = achar(10)
    text = ""
    b => pick(s, stat, errmsg)
    if (.not. associated(b)) return
    st = c_settings_info_count(count)
    if (st == 0) then
      do i = 0, count - 1
        st = c_settings_info(i, info, det)
        if (st /= 0) exit
        key = c_text(info%key, info%key_len)
        c%value = nan_value()  ! a key that cannot be read has no value
        c%std_dev = nan_value()
        if (c_settings_get(b, key, int(len(key), c_size_t), c, det) /= 0) then
          c%value = nan_value()
          c%std_dev = nan_value()
        end if
        write (nums, "(es24.16e3,a,es24.16e3)") c%value, tab, c%std_dev
        text = text // key // tab // trim(adjustl(nums(1:24))) // tab // trim(adjustl(nums(26:))) // tab // &
               c_text(info%unit, info%unit_len) // tab // c_text(info%citation, info%citation_len) // tab // &
               c_text(info%locator, info%locator_len) // tab // c_text(info%text, info%text_len) // lf
      end do
    end if
    call report(st, det, stat, errmsg)
  end function describe_settings

end module rmb_core
