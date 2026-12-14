program named_arguments
  implicit none
  print '(A)', connect(tls = .true., port = 443, host = 'example.com')
contains
  function connect(host, port, tls) result(url)
    character(len=*), intent(in) :: host
    integer, intent(in) :: port
    logical, intent(in) :: tls
    character(len=:), allocatable :: url
    character(len=16) :: port_text
    write(port_text, '(I0)') port
    if (tls) then
      url = 'https://' // host // ':' // trim(port_text)
    else
      url = 'http://' // host // ':' // trim(port_text)
    end if
  end function connect
end program named_arguments
