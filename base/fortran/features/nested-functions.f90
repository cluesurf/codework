module geometry_module
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
contains
  real(real64) function hypotenuse(width, height)
    real(real64), intent(in) :: width, height
    hypotenuse = sqrt(square(width) + square(height))
  contains
    real(real64) function square(value)
      real(real64), intent(in) :: value
      square = value * value
    end function square
  end function hypotenuse
end module geometry_module

program nested_functions
  use, intrinsic :: iso_fortran_env, only: real64
  use geometry_module, only: hypotenuse
  implicit none
  print '(F0.1)', hypotenuse(3.0_real64, 4.0_real64)
  print '(F0.1)', hypotenuse(5.0_real64, 12.0_real64)
end program nested_functions
