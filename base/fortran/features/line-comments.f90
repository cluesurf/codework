program line_comments
  implicit none
  print '(I0)', double_value(6)
  print '(I0)', double_value(-3)
contains
  ! Return twice the input integer.
  integer function double_value(n)
    integer, intent(in) :: n
    double_value = 2 * n  ! Multiply by 2
  end function double_value
end program line_comments
