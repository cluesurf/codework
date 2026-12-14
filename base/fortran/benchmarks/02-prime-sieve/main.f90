program prime_sieve
  use, intrinsic :: iso_fortran_env, only: int8, int64, real64
  implicit none

  character(len=64) :: arg
  integer :: argc, ios
  integer(int64) :: limit, p, m, i, root, count_p, last_prime, total
  integer(int8), allocatable :: is_prime(:)

  limit = 100000_int64
  argc = command_argument_count()
  if (argc >= 1) then
    call get_command_argument(1, arg)
    read(arg, *, iostat=ios) limit
    if (ios /= 0) limit = 100000_int64
  end if

  if (limit < 2_int64) then
    write(*, '(A)') '0 0 0'
    stop
  end if

  allocate(is_prime(0:limit))
  is_prime = 1_int8
  is_prime(0) = 0_int8
  is_prime(1) = 0_int8

  root = int(sqrt(real(limit, real64)), int64)
  do p = 2_int64, root
    if (is_prime(p) == 1_int8) then
      do m = p * p, limit, p
        is_prime(m) = 0_int8
      end do
    end if
  end do

  count_p = 0_int64
  last_prime = 0_int64
  total = 0_int64

  do i = 2_int64, limit
    if (is_prime(i) == 1_int8) then
      count_p = count_p + 1_int64
      last_prime = i
      total = total + i
    end if
  end do

  write(*, '(I0, 1X, I0, 1X, I0)') count_p, last_prime, total
  deallocate(is_prime)
end program prime_sieve
