module code_module
  implicit none
contains
  function greeting() result(msg)
    character(len=13) :: msg
    msg = 'Hello, world!'
  end function greeting
end module code_module
