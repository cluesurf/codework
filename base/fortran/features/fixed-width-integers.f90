program fixed_width_integers
  use, intrinsic :: iso_fortran_env, only: int8, int16, int64
  implicit none
  ! Fortran iso_fortran_env provides exact-width signed integer kinds
  integer(int8) :: small = 127_int8
  integer(int16) :: port = 32767_int16
  integer(int64) :: counter = 1000000000000_int64

  print '(I0,1X,I0)', storage_size(small) / 8, small
  print '(I0,1X,I0)', storage_size(port) / 8, port
  print '(I0,1X,I0)', storage_size(counter) / 8, counter
end program fixed_width_integers
