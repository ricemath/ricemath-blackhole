! Written by tools/gen_fortran.py from capi/include/ricemath_blackhole.h. Do not edit.
module rmb_kinds
  implicit none
  private
  public :: rmb_kind_name

  integer, parameter, public :: rmb_ok = 0
  integer, parameter, public :: rmb_null_pointer = 1
  integer, parameter, public :: rmb_internal = 2
  integer, parameter, public :: rmb_bad_argument = 3
  integer, parameter, public :: rmb_buffer_too_small = 4
  integer, parameter, public :: rmb_error_out_of_range = 10
  integer, parameter, public :: rmb_error_not_finite = 11
  integer, parameter, public :: rmb_uncertain_bad_std_dev = 20
  integer, parameter, public :: rmb_uncertain_bad_correlation = 21
  integer, parameter, public :: rmb_uncertain_unavailable = 22
  integer, parameter, public :: rmb_config_unknown_key = 30
  integer, parameter, public :: rmb_config_unknown_set = 31
  integer, parameter, public :: rmb_config_bad_number = 32
  integer, parameter, public :: rmb_config_out_of_range = 33
  integer, parameter, public :: rmb_config_negative_std_dev = 34
  integer, parameter, public :: rmb_config_bad_syntax = 35
  integer, parameter, public :: rmb_config_too_deep = 36
  integer, parameter, public :: rmb_config_duplicate_key = 37
  integer, parameter, public :: rmb_config_duplicate_section = 38
  integer, parameter, public :: rmb_config_not_supported = 39
  integer, parameter, public :: rmb_warning_none = 0
  integer, parameter, public :: rmb_warning_near_limit = 1
  integer, parameter, public :: rmb_warning_outside_calibration = 2

contains

  function rmb_kind_name(kind) result(name)
    integer, intent(in) :: kind
    character(len=:), allocatable :: name
    select case (kind)
    case (0); name = "Ok"
    case (1); name = "NullPointer"
    case (2); name = "Internal"
    case (3); name = "BadArgument"
    case (4); name = "BufferTooSmall"
    case (10); name = "OutOfRange"
    case (11); name = "NotFinite"
    case (20); name = "BadStdDev"
    case (21); name = "BadCorrelation"
    case (22); name = "Unavailable"
    case (30); name = "UnknownKey"
    case (31); name = "UnknownSet"
    case (32); name = "BadNumber"
    case (33); name = "OutOfRange"
    case (34); name = "NegativeStdDev"
    case (35); name = "BadSyntax"
    case (36); name = "TooDeep"
    case (37); name = "DuplicateKey"
    case (38); name = "DuplicateSection"
    case (39); name = "NotSupported"
    case default; name = "Status"
    end select
  end function rmb_kind_name

end module rmb_kinds
