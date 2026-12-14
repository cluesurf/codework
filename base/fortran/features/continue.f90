program continue_demo
  implicit none
  print '(I0)', sum_positive([3, -1, 4, -2, 5])
  print '(I0)', sum_positive([-5, -1])
contains
  integer function sum_positive(items)
    integer, intent(in) :: items(:)
    integer :: index, total
    total = 0
    do index = 1, size(items)
      if (items(index) < 0) cycle
      total = total + items(index)
    end do
    sum_positive = total
  end function sum_positive
end program continue_demo
