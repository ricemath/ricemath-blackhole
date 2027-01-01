! Helpers of the tests: check, read a file, split text, find the repository root.
module rmb_testutil
  implicit none
  private
  public :: check, finish, repo_root, slurp, split_lines, split_tabs, parse_real, failures

  integer, save :: failures = 0

contains

  subroutine check(ok, msg)
    logical, intent(in) :: ok
    character(len=*), intent(in) :: msg
    if (.not. ok) then
      failures = failures + 1
      if (failures <= 20) print "(a)", "FAIL: " // msg
    end if
  end subroutine check

  subroutine finish(name)
    character(len=*), intent(in) :: name
    if (failures > 0) then
      print "(a,i0,a)", name // ": ", failures, " checks failed"
      error stop 1
    end if
    print "(a)", name // ": passed"
  end subroutine finish

  ! The repository root: RMB_REPO_ROOT, or the folder above fortran/.
  function repo_root() result(root)
    character(len=:), allocatable :: root
    character(len=4096) :: buf
    integer :: n, st
    call get_environment_variable("RMB_REPO_ROOT", buf, length=n, status=st)
    if (st == 0 .and. n > 0) then
      root = trim(buf(1:n))
    else
      root = ".."
    end if
  end function repo_root

  function slurp(path) result(text)
    character(len=*), intent(in) :: path
    character(len=:), allocatable :: text
    integer :: unit, ios
    integer(8) :: n
    open (newunit=unit, file=path, access="stream", form="unformatted", status="old", action="read", iostat=ios)
    if (ios /= 0) then
      text = ""
      call check(.false., "cannot read " // path)
      return
    end if
    inquire (unit=unit, size=n)
    allocate (character(len=n) :: text)
    read (unit) text
    close (unit)
  end function slurp

  subroutine split_lines(text, lines, count)
    character(len=*), intent(in) :: text
    character(len=:), allocatable, intent(out) :: lines(:)
    integer, intent(out) :: count
    integer :: i, start, width
    width = 1
    start = 1
    count = 0
    do i = 1, len(text) + 1
      if (i == len(text) + 1 .or. text(min(i, len(text)):min(i, len(text))) == achar(10)) then
        if (i <= len(text) .or. start <= len(text)) then
          width = max(width, i - start)
          count = count + 1
        end if
        start = i + 1
      end if
    end do
    allocate (character(len=width) :: lines(max(count, 1)))
    lines = ""
    start = 1
    count = 0
    do i = 1, len(text) + 1
      if (i == len(text) + 1 .or. text(min(i, len(text)):min(i, len(text))) == achar(10)) then
        if (i <= len(text) .or. start <= len(text)) then
          count = count + 1
          lines(count) = text(start:i - 1)
        end if
        start = i + 1
      end if
    end do
  end subroutine split_lines

  ! Cells of a line, separated by tabs; an empty cell stays empty.
  subroutine split_tabs(line, cells, count)
    character(len=*), intent(in) :: line
    character(len=*), intent(out) :: cells(:)
    integer, intent(out) :: count
    integer :: i, start
    count = 0
    start = 1
    cells = ""
    do i = 1, len_trim(line) + 1
      if (i <= len_trim(line)) then
        if (line(i:i) /= achar(9)) cycle
      end if
      count = count + 1
      if (count <= size(cells)) cells(count) = line(start:i - 1)
      start = i + 1
    end do
  end subroutine split_tabs

  function parse_real(text, ok) result(x)
    use, intrinsic :: ieee_arithmetic, only: ieee_value, ieee_quiet_nan, ieee_positive_inf, ieee_negative_inf
    character(len=*), intent(in) :: text
    logical, intent(out) :: ok
    real(8) :: x
    integer :: ios
    ok = .true.
    select case (trim(adjustl(text)))
    case ("inf"); x = ieee_value(x, ieee_positive_inf)
    case ("-inf"); x = ieee_value(x, ieee_negative_inf)
    case ("nan"); x = ieee_value(x, ieee_quiet_nan)
    case default
      read (text, *, iostat=ios) x
      ok = ios == 0
      if (.not. ok) x = 0
    end select
  end function parse_real

end module rmb_testutil
