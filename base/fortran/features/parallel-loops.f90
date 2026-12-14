program parallel_loops
  implicit none
  integer, allocatable :: squared(:), empty_result(:)
  squared = parallel_square([1, 2, 3, 4, 5, 6])
  empty_result = parallel_square([integer ::])
  print '(6(I0,1X))', squared
  print '(I0)', size(empty_result)
contains
  function parallel_square(xs) result(ys)
    integer, intent(in) :: xs(:)
    integer, allocatable :: ys(:)
    integer :: index
    allocate(ys(size(xs)))
    do concurrent (index = 1:size(xs))
      ys(index) = xs(index) * xs(index)
    end do
  end function parallel_square
end program parallel_loops
