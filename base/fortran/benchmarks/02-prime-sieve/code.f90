module code_module
  use, intrinsic :: iso_fortran_env, only: int8, int64, real64
  implicit none
contains
  subroutine sieve(limit, count_p, last_prime, total)
    integer(int64), intent(in) :: limit
    integer(int64), intent(out) :: count_p, last_prime, total
    integer(int64) :: p, m, i, root
    integer(int8), allocatable :: is_prime(:)

    count_p = 0_int64
    last_prime = 0_int64
    total = 0_int64

    if (limit < 2_int64) return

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

    do i = 2_int64, limit
      if (is_prime(i) == 1_int8) then
        count_p = count_p + 1_int64
        last_prime = i
        total = total + i
      end if
    end do

    deallocate(is_prime)
  end subroutine sieve
end module code_module
