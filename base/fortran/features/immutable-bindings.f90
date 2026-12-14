program immutable_bindings
  implicit none
  integer, parameter :: port = 8080
  integer :: next_port

  next_port = port + 1
  ! port = 9090  ! compile error: cannot assign to a PARAMETER constant
  print '(I0)', next_port
end program immutable_bindings
