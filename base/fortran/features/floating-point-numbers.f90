program floating_point_numbers
  use, intrinsic :: iso_fortran_env, only: real64
  use, intrinsic :: ieee_arithmetic, only: ieee_is_nan, ieee_is_finite
  implicit none
  real(real64) :: zero, infinity_value, nan_value

  zero = 0.0_real64
  infinity_value = 1.0_real64 / zero
  nan_value = zero / zero

  print '(F0.15)', circle_area(2.5_real64)
  print '(L1,1X,L1,1X,L1)', .not. ieee_is_finite(infinity_value), ieee_is_nan(nan_value), (nan_value /= nan_value)
contains
  real(real64) function circle_area(radius)
    real(real64), intent(in) :: radius
    circle_area = 3.141592653589793_real64 * radius * radius
  end function circle_area
end program floating_point_numbers
