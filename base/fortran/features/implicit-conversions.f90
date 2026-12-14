module meters_module
  implicit none
  type :: meters
    integer :: amount
  end type meters

  interface assignment(=)
    module procedure integer_to_meters
  end interface assignment(=)

  interface walk_distance
    module procedure walk_meters, walk_integer
  end interface walk_distance
contains
  subroutine integer_to_meters(left, right)
    type(meters), intent(out) :: left
    integer, intent(in) :: right
    left%amount = right
  end subroutine integer_to_meters

  function walk_meters(distance) result(text)
    type(meters), intent(in) :: distance
    character(len=:), allocatable :: text
    character(len=20) :: buffer
    write(buffer, '(I0,A)') distance%amount, 'm'
    text = trim(buffer)
  end function walk_meters

  function walk_integer(raw) result(text)
    integer, intent(in) :: raw
    type(meters) :: converted
    character(len=:), allocatable :: text
    converted = raw
    text = walk_meters(converted)
  end function walk_integer
end module meters_module

program implicit_conversions
  use meters_module
  implicit none
  print '(A)', walk_distance(5)
  print '(A)', walk_distance(meters(12))
end program implicit_conversions
