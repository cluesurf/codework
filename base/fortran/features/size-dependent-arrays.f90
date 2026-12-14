program size_dependent_arrays
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  real(real64), parameter :: left(2) = [1.0_real64, 2.0_real64]
  real(real64), parameter :: right(2) = [3.0_real64, 4.0_real64]

  print '(F0.1)', dot_equal(2, left, right)
  ! Passing mismatched explicit sizes (e.g. size 2 and size 3) violates the shared n bound
contains
  real(real64) function dot_equal(n, a, b)
    integer, intent(in) :: n
    real(real64), intent(in) :: a(n), b(n)
    dot_equal = dot_product(a, b)
  end function dot_equal
end program size_dependent_arrays
