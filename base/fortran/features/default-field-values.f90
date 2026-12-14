program default_field_values
  implicit none
  type :: server_options
    character(len=32) :: host = 'localhost'
    integer :: port = 8080
    logical :: tls = .false.
  end type server_options

  type(server_options) :: options
  options = server_options(port=9000)
  print '(A,1X,I0,1X,L1)', trim(options%host), options%port, options%tls
end program default_field_values
