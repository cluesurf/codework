program shift_operators
  use, intrinsic :: iso_fortran_env, only: int32
  implicit none
  integer(int32) :: left_shifted, arithmetic_right, logical_right

  left_shifted = shiftl(3_int32, 2)
  arithmetic_right = shifta(-16_int32, 2)
  logical_right = shiftr(-16_int32, 2)

  print '(I0,1X,I0,1X,I0)', left_shifted, arithmetic_right, logical_right
end program shift_operators
