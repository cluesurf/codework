! Compile directly to native binary: gfortran -O2 native-compilation.f90 -o hello
program hello
  implicit none
  print '(A)', 'Hello, Ada!'
end program hello
