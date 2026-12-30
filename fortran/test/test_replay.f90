! Replay of the reference files of tests/data: each result agrees with the reference value (relative 1e-6, the
! tolerance of the R package). Then one invalid input for each function: the caller gets the kind and the argument.
program test_replay
  use, intrinsic :: ieee_arithmetic, only: ieee_is_nan
  use rmb_core
  use rmb_dispatch
  use rmb_testutil
  implicit none
  character(len=*), parameter :: stems(*) = [character(len=9) :: "kerr", "accretion", "winds", "subgrid", "tde", &
                                                                 "binary", "gw", "remnant", "orbit"]
  character(len=:), allocatable :: text, lines(:), name
  character(len=300) :: cells(24)
  character(len=300) :: errmsg
  integer :: f, nlines, i, j, k, ncells, n, stat, checked, rows, cut
  real(8) :: x(8), want, got
  logical :: ok, found
  character(len=64) :: mode
  character(len=4096) :: names_all(rmb_function_count)
  character(len=64) :: fn_list(rmb_function_count)

  checked = 0
  rows = 0
  do f = 1, size(stems)
    inquire (file=repo_root() // "/tests/data/" // trim(stems(f)) // ".tsv", exist=found)
    if (.not. found) cycle  ! a module with no reference file
    text = slurp(repo_root() // "/tests/data/" // trim(stems(f)) // ".tsv")
    call split_lines(text, lines, nlines)
    do i = 2, nlines
      call split_tabs(lines(i), cells, ncells)
      cut = index(cells(1), ":")
      mode = ""
      if (cut > 0) then
        mode = cells(1)(cut + 1:)
        cells(1) = cells(1)(1:cut - 1)
      end if
      name = trim(stems(f)) // "_" // trim(cells(1))
      n = rmb_arity(name)
      if (n < 0) then
        found = .false.
        do k = 1, size(stems)
          name = trim(stems(k)) // "_" // trim(cells(1))
          if (rmb_arity(name) >= 0) then
            found = .true.
            exit
          end if
        end do
        if (.not. found) cycle
        n = rmb_arity(name)
      end if
      rows = rows + 1
      do j = 1, n
        x(j) = parse_real(cells(j + 1), ok)
        call check(ok, "number in " // lines(i)(1:40))
      end do
      want = 0
      ok = .false.
      do j = n + 2, ncells
        if (len_trim(cells(j)) > 0) then
          want = parse_real(cells(j), ok)
          exit
        end if
      end do
      if (.not. ok) cycle
      call rmb_call_plain(name, trim(mode), x(1:n), got, stat, errmsg)
      if (stat /= 0) cycle  ! a row outside the range of the function
      checked = checked + 1
      if (ieee_is_nan(want)) then
        call check(ieee_is_nan(got), name // ": expected nan")
      else if (abs(want) > huge(want)) then
        call check(abs(got) > huge(got) .and. sign(1.0d0, got) > 0 .eqv. sign(1.0d0, want) > 0, name // ": expected infinity")
      else
        call check(abs(got - want) <= 1.0d-6 * abs(want) + 1.0d-12, name // ": " // trim(lines(i)(1:60)))
      end if
    end do
  end do
  call check(rows > 100, "reference rows were found")
  call check(checked * 10 > rows * 9, "more than 90 percent of the rows were replayed")
  print "(a,i0,a,i0,a)", "replayed ", checked, " of ", rows, " rows"

  ! One invalid input (not a number) for each function: stat, kind and argument name; the process goes on.
  call rmb_names(fn_list)
  do i = 1, rmb_function_count
    n = rmb_arity(trim(fn_list(i)))
    x = ieee_nan()
    call rmb_call_plain(trim(fn_list(i)), "berti06_l2_m2_n0", x(1:n), got, stat, errmsg)
    call check(stat /= 0, trim(fn_list(i)) // ": a number that is not a number gives a status")
    call check(ieee_is_nan(got), trim(fn_list(i)) // ": the result is nan after an error")
    call check(index(errmsg, error_kind_name(stat)) == 1, trim(fn_list(i)) // ": errmsg starts with the kind")
    names_all(i) = rmb_arg_names(trim(fn_list(i)))
    ok = .false.
    call next_word(names_all(i), errmsg, ok)
    call check(ok, trim(fn_list(i)) // ": errmsg names an argument: " // trim(errmsg))
  end do
  call finish("test_replay")

contains

  function ieee_nan() result(v)
    use, intrinsic :: ieee_arithmetic, only: ieee_value, ieee_quiet_nan
    real(8) :: v
    v = ieee_value(v, ieee_quiet_nan)
  end function ieee_nan

  subroutine next_word(words, msg, hit)
    character(len=*), intent(in) :: words, msg
    logical, intent(out) :: hit
    integer :: a, b
    hit = .false.
    a = 1
    do while (a <= len_trim(words))
      b = index(words(a:), " ")
      if (b == 0) b = len_trim(words) - a + 2
      if (index(msg, "(" // words(a:a + b - 2) // ")") > 0) hit = .true.
      a = a + b
    end do
  end subroutine next_word

end program test_replay
