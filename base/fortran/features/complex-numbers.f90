program complex_numbers
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  complex(real64), parameter :: first = (3.0_real64, 4.0_real64)
  complex(real64), parameter :: second = (1.0_real64, -2.0_real64)
  complex(real64) :: total, product_value

  total = first + second
  product_value = first * second

  print '(F0.1,1X,F0.1)', real(total), aimag(total)
  print '(F0.1,1X,F0.1)', real(product_value), aimag(product_value)
  print '(F0.1)', abs(first)
end program complex_numbers
