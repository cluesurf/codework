! Format deterministically with fprettify: fprettify -i 2 formatter.f90
program formatter
  implicit none
  print '(A)', greet('Ada')
contains
  function greet(name) result(message)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: message
    message = 'Hello, ' // name // '!'
  end function greet
end program formatter
