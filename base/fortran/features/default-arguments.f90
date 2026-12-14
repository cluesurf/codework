program default_arguments
  implicit none
  print '(A)', greet('Ada')
  print '(A)', greet('Ada', '?')
contains
  function greet(name, punctuation) result(message)
    character(len=*), intent(in) :: name
    character(len=*), intent(in), optional :: punctuation
    character(len=:), allocatable :: message, mark
    if (present(punctuation)) then
      mark = punctuation
    else
      mark = '!'
    end if
    message = 'Hello, ' // name // mark
  end function greet
end program default_arguments
