program ieee_754_rounding_modes
  use, intrinsic :: ieee_arithmetic
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  real(real64) :: one, three, upward_result, downward_result

  one = 1.0_real64
  three = 3.0_real64

  call ieee_set_rounding_mode(ieee_up)
  upward_result = one / three

  call ieee_set_rounding_mode(ieee_down)
  downward_result = one / three

  call ieee_set_rounding_mode(ieee_nearest)
  print '(L1,1X,L1)', upward_result > downward_result, (upward_result - downward_result) > 0.0_real64
end program ieee_754_rounding_modes
