! fpm.toml:
! name = "hello-demo"
! version = "0.1.0"
!
! Build and run with Fortran Package Manager: fpm build && fpm run
program hello_demo
  implicit none
  print '(A)', 'hello-demo'
end program hello_demo
