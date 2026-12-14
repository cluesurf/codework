module describe_module
  implicit none
  interface describe
    module procedure describe_integer, describe_text, describe_pair
  end interface describe
contains
  function describe_integer(value) result(output)
    integer, intent(in) :: value
    character(len=:), allocatable :: output
    character(len=24) :: buffer
    write(buffer, '(A,I0)') 'int: ', value
    output = trim(buffer)
  end function describe_integer

  function describe_text(value) result(output)
    character(len=*), intent(in) :: value
    character(len=:), allocatable :: output
    output = 'text: ' // value
  end function describe_text

  function describe_pair(first, second) result(output)
    integer, intent(in) :: first, second
    character(len=:), allocatable :: output
    character(len=24) :: buffer
    write(buffer, '(A,I0)') 'pair: ', first + second
    output = trim(buffer)
  end function describe_pair
end module describe_module

program overload_resolution
  use describe_module
  implicit none
  print '(A)', describe(42)
  print '(A)', describe('hi')
  print '(A)', describe(3, 4)
end program overload_resolution
