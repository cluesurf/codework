program optional_semicolons
  implicit none
  print '(I0)', sum_pair(3, 4)
  print '(I0)', sum_pair(0, 0)
contains
  integer function sum_pair(a, b)
    integer, intent(in) :: a, b
    integer :: left, right
    left = a + 1
    right = b + 1
    sum_pair = left + right
  end function sum_pair
end program optional_semicolons
