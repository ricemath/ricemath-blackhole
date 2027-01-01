! Coverage: each function of capi/include/ricemath_blackhole.h has a Fortran form (plain, with settings, uncertain,
! propagate), or fortran/README.md names it on a line with "Reason:" and a reason that is not "not written yet".
! The names are read from the header; the test fails when it finds none. A copy of the sources without one
! function must fail the test and name the function.
program test_coverage
  use rmb_testutil
  implicit none
  character(len=*), parameter :: families(*) = [character(len=9) :: "accretion", "binary", "gw", "kerr", "orbit", &
                                                                    "remnant", "subgrid", "tde", "winds"]
  character(len=:), allocatable :: header, src, readme, missing, mutated
  integer :: at, n

  header = slurp(repo_root() // "/capi/include/ricemath_blackhole.h")
  src = slurp("src/generated/rmb_functions.f90") // slurp("src/rmb_core.f90")
  readme = slurp("README.md")

  call coverage(header, src, readme, missing, n)
  call check(n > 100, "the header has functions")
  call check(len_trim(missing) == 0, "missing: " // trim(missing))
  print "(a,i0,a)", "coverage: ", n, " functions in the header"

  ! A copy without one function fails and names it.
  mutated = src
  at = index(mutated, "function kerr_isco_radius_rg_r(")
  call check(at > 0, "the function is in the sources")
  mutated(at:at + 30) = "function kerr_isco_radius_rg_X("
  call coverage(header, mutated, readme, missing, n)
  call check(index(missing, "rm_blackhole_kerr_isco_radius_rg ") > 0, "a missing function is named: " // trim(missing))

  ! Given a missing batch wrapper, coverage names it even when the C interface remains.
  mutated = src
  at = index(mutated, "subroutine batch_horizon_radius_rg(")
  call check(at > 0, "the batch wrapper is in the sources")
  if (at > 0) mutated(at:at + 9) = "xxxxxxxxxx"
  call coverage(header, mutated, readme, missing, n)
  call check(index(missing, "rm_blackhole_batch_horizon_radius_rg ") > 0, &
             "a missing batch wrapper is named: " // trim(missing))

  ! "not written yet" is no reason.
  mutated = src
  at = index(mutated, "function kerr_isco_radius_rg_m(")
  mutated(at:at + 30) = "function kerr_isco_radius_rg_X("
  readme = readme // achar(10) // "`rm_blackhole_kerr_isco_radius_rg_u` Reason: not written yet" // achar(10)
  call coverage(header, mutated, readme, missing, n)
  call check(index(missing, "rm_blackhole_kerr_isco_radius_rg_u ") > 0, "no reason is accepted: " // trim(missing))
  call finish("test_coverage")

contains

  subroutine coverage(h, sources, doc, list, count)
    character(len=*), intent(in) :: h, sources, doc
    character(len=:), allocatable, intent(out) :: list
    integer, intent(out) :: count
    character(len=:), allocatable :: lines(:)
    integer :: nl, i, e, k
    character(len=:), allocatable :: cname, base, form
    logical :: ok
    list = ""
    count = 0
    call split_lines(h, lines, nl)
    do i = 1, nl
      if (lines(i)(1:20) /= "int32_t rm_blackhole") cycle
      e = index(lines(i), "(")
      cname = lines(i)(9:e - 1)
      count = count + 1
      ok = .false.
      if (cname(14:) == "") cycle
      if (index(cname, "rm_blackhole_settings_") == 1) then
        ok = index(sources, 'name="' // cname // '"') > 0
      else if (index(cname, "rm_blackhole_batch_") == 1) then
        ok = index(sources, "subroutine " // cname(14:) // "(") > 0 .and. &
             index(sources, 'name="' // cname // '"') > 0
      else
        base = cname(14:)
        form = "r"
        if (ends(base, "_propagate")) then
          form = "propagate"
          base = base(1:len(base) - 10)
        else if (ends(base, "_with")) then
          form = "with"
          base = base(1:len(base) - 5)
        else if (ends(base, "_u")) then
          form = "m"
          base = base(1:len(base) - 2)
        end if
        k = 0
        do e = 1, size(families)
          if (index(base, trim(families(e)) // "_") == 1) k = e
        end do
        if (k == 0) then
          list = list // cname // " (no family) "
          cycle
        end if
        select case (form)
        case ("propagate"); ok = index(sources, "function " // base // "_propagate(") > 0
        case ("with"); ok = index(sources, "function c_" // base // "_with(") > 0 .and. &
                            index(sources, "bind" // "(c, name=" // achar(34) // cname // achar(34) // ")") > 0
        case default; ok = index(sources, "function " // base // "_" // form // "(") > 0
        end select
      end if
      if (.not. ok) ok = named_with_reason(doc, cname)
      if (.not. ok) list = list // cname // " "
    end do
  end subroutine coverage

  function ends(text, tail) result(yes)
    character(len=*), intent(in) :: text, tail
    logical :: yes
    yes = len(text) > len(tail)
    if (yes) yes = text(len(text) - len(tail) + 1:) == tail
  end function ends

  ! A line of the README that names the function in backticks, has "Reason:" and is not "not written yet".
  function named_with_reason(doc, cname) result(yes)
    character(len=*), intent(in) :: doc, cname
    logical :: yes
    character(len=:), allocatable :: lines(:)
    integer :: nl, i
    yes = .false.
    call split_lines(doc, lines, nl)
    do i = 1, nl
      if (index(lines(i), "`" // cname // "`") > 0 .and. index(lines(i), "Reason:") > 0 &
          .and. index(lines(i), "not written yet") == 0) yes = .true.
    end do
  end function named_with_reason

end program test_coverage
