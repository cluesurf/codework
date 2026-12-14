program counted_loops
  implicit none
  print '(I0)', sum_squares(1, 5)
  print '(I0)', sum_squares(1, 3)
contains
  integer function sum_squares(first, last)
    integer, intent(in) :: first, last
    integer :: i, total
    total = 0
    do i = first, last, 1
      total = total + i * i
    end do
    sum_squares = total
  end function sum_squares
end program counted_loops
