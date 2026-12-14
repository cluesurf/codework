program bit_manipulation_intrinsics
  use, intrinsic :: iso_fortran_env, only: int32
  implicit none
  integer(int32) :: sample, ones, leading_zeros, rotated

  sample = int(z'000000F5', int32)
  call inspect_bits(sample, ones, leading_zeros, rotated)
  print '(I0,1X,I0,1X,Z8.8)', ones, leading_zeros, rotated
contains
  subroutine inspect_bits(value, popcount, leading_zero_count, rotated_left)
    integer(int32), intent(in) :: value
    integer(int32), intent(out) :: popcount, leading_zero_count, rotated_left
    popcount = popcnt(value)
    leading_zero_count = leadz(value)
    rotated_left = ishftc(value, 4)
  end subroutine inspect_bits
end program bit_manipulation_intrinsics
