program slices
  implicit none
  integer :: items(5) = [10, 20, 30, 40, 50]
  ! 1-based inclusive section items(2:4) borrows [20, 30, 40] without copying
  print '(I0)', sum_slice(items(2:4))
contains
  integer function sum_slice(segment)
    integer, intent(in) :: segment(:)
    sum_slice = sum(segment)
  end function sum_slice
end program slices
