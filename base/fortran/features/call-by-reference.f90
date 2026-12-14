program call_by_reference
  implicit none
  integer :: alpha, beta
  alpha = 10
  beta = 25
  call swap_values(alpha, beta)
  print '(I0,1X,I0)', alpha, beta
contains
  subroutine swap_values(left, right)
    integer, intent(inout) :: left, right
    integer :: saved
    saved = left
    left = right
    right = saved
  end subroutine swap_values
end program call_by_reference
