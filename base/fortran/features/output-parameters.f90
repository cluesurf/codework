program output_parameters
  implicit none
  integer :: port
  logical :: ok

  ok = try_parse_port('8080', port)
  print '(L1,1X,I0)', ok, port
  ok = try_parse_port('abc', port)
  print '(L1,1X,I0)', ok, port
contains
  logical function try_parse_port(text, port)
    character(len=*), intent(in) :: text
    integer, intent(out) :: port
    integer :: parsed, status
    read(text, *, iostat=status) parsed
    if (status == 0) then
      port = parsed
      try_parse_port = .true.
    else
      port = 0
      try_parse_port = .false.
    end if
  end function try_parse_port
end program output_parameters
