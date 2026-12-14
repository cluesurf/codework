program prime_sieve
  use, intrinsic :: iso_fortran_env, only: int64
  use code_module
  implicit none

  character(len=64) :: arg
  integer :: argc, ios
  integer(int64) :: limit, count_p, last_prime, total

  limit = 1000000_int64
  argc = command_argument_count()
  if (argc >= 1) then
    call get_command_argument(1, arg)
    read(arg, *, iostat=ios) limit
    if (ios /= 0) limit = 1000000_int64
  end if

  call sieve(limit, count_p, last_prime, total)
  write(*, '(I0, 1X, I0, 1X, I0)') count_p, last_prime, total
end program prime_sieve
