module stats_module
  implicit none
contains
  integer function min_value(a, b)
    integer, intent(in) :: a, b
    min_value = merge(a, b, a < b)
  end function min_value

  integer function max_value(a, b)
    integer, intent(in) :: a, b
    max_value = merge(a, b, a > b)
  end function max_value

  integer function abs_value(x)
    integer, intent(in) :: x
    abs_value = merge(-x, x, x < 0)
  end function abs_value
end module stats_module

program selective_imports
  use stats_module, only: min_value, max_value
  implicit none
  print '(I0,1X,I0)', min_value(3, 7), max_value(3, 7)
  ! print '(I0)', abs_value(-3)  ! compile error: not imported by ONLY list
end program selective_imports
