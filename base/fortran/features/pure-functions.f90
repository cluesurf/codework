program pure_functions
  implicit none
  print '(I0)', square_sum(3, 4)
contains
  pure integer function square_sum(a, b)
    integer, intent(in) :: a, b
    ! print *, a  ! compile error: external I/O is forbidden in a PURE function
    square_sum = a * a + b * b
  end function square_sum
end program pure_functions
