! Build standalone static binary (Linux): gfortran -O2 -static single-static-binary-distribution.f90 -o hello
program hello
  implicit none
  print '(A)', 'Hello, Ada!'
end program hello
