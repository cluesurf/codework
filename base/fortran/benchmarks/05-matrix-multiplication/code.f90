module code_module
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none

contains

  subroutine multiply_matrices(n, a, b, trace, total_sum, c00, cmid, clast)
    integer, intent(in) :: n
    real(real64), intent(in) :: a(n, n), b(n, n)
    real(real64), intent(out) :: trace, total_sum, c00, cmid, clast
    real(real64), allocatable :: c(:,:)
    integer :: i, mid1

    allocate(c(n, n))
    c = matmul(a, b)

    trace = 0.0_real64
    do i = 1, n
      trace = trace + c(i, i)
    end do
    total_sum = sum(c)
    mid1 = n / 2 + 1
    c00 = c(1, 1)
    cmid = c(mid1, mid1)
    clast = c(n, n)

    deallocate(c)
  end subroutine multiply_matrices

end module code_module
