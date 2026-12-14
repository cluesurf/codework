module vec2_module
  implicit none
  type :: vec2
    integer :: x, y
  end type vec2

  interface operator(+)
    module procedure add_vec2
  end interface operator(+)
contains
  type(vec2) function add_vec2(left, right)
    type(vec2), intent(in) :: left, right
    add_vec2 = vec2(left%x + right%x, left%y + right%y)
  end function add_vec2
end module vec2_module

program operator_overloading
  use vec2_module
  implicit none
  type(vec2) :: total
  total = vec2(1, 2) + vec2(3, 4)
  print '(I0,1X,I0)', total%x, total%y
end program operator_overloading
