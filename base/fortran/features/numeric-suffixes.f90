program numeric_suffixes
  use, intrinsic :: iso_fortran_env, only: int8, int64, real32
  implicit none
  ! Fortran numeric kind suffixes fix bit width directly at each literal
  integer(int8), parameter :: small = 127_int8
  integer(int64), parameter :: wide = 1000_int64
  real(real32), parameter :: ratio = 0.5_real32

  print '(I0,1X,I0,1X,I0)', storage_size(small) / 8, storage_size(wide) / 8, storage_size(ratio) / 8
  print '(I0,1X,I0,1X,F3.1)', small, wide, ratio
end program numeric_suffixes
