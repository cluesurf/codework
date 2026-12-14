! Build with whole-program LTO: gfortran -O2 -flto link-time-optimization.f90 -o app
module math_unit
  implicit none
contains
  integer function double_value(x)
    integer, intent(in) :: x
    double_value = x * 2
  end function double_value
end module math_unit

program main_unit
  use math_unit, only: double_value
  implicit none
  print '(I0)', double_value(21)
end program main_unit
