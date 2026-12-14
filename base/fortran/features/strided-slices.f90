program strided_slices
  implicit none
  integer :: numbers(8) = [0, 1, 2, 3, 4, 5, 6, 7]
  ! 1-based stride-2 section selects elements at indices 2, 4, 6 -> [1, 3, 5]
  print '(3(I0,1X))', numbers(2:6:2)
end program strided_slices
