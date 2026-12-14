program early_return
  implicit none
  print '(I0)', first_even([1, 3, 8, 10])
  print '(I0)', first_even([1, 3, 5])
contains
  integer function first_even(numbers)
    integer, intent(in) :: numbers(:)
    integer :: index
    do index = 1, size(numbers)
      if (mod(numbers(index), 2) == 0) then
        first_even = numbers(index)
        return
      end if
    end do
    first_even = -1
  end function first_even
end program early_return
