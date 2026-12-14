! Index with fortls for LSP hover type signatures and go-to-definition.
program language_server
  implicit none
  ! fortls hover on greet reports: function greet(name) result(message)
  print '(A)', greet('Ada')
contains
  function greet(name) result(message)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: message
    message = 'Hello, ' // name // '!'
  end function greet
end program language_server
