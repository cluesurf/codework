! Build shared library: gfortran -shared -fPIC dynamic-shared-library-export.f90 -o libmath_export.so
module math_export
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
contains
  integer(c_int) function multiply_values(a, b) bind(c, name='multiplyValues')
    integer(c_int), value :: a, b
    multiply_values = a * b
  end function multiply_values
end module math_export
