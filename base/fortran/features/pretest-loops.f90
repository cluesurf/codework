program pretest_loops
  implicit none
  print '(I0)', halvings(16)
  print '(I0)', halvings(1)
contains
  integer function halvings(start_value)
    integer, intent(in) :: start_value
    integer :: current, steps
    current = start_value
    steps = 0
    do while (current > 1)
      current = current / 2
      steps = steps + 1
    end do
    halvings = steps
  end function halvings
end program pretest_loops
