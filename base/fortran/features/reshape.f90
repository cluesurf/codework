program reshape_demo
  implicit none
  integer, parameter :: flat(6) = [1, 2, 3, 4, 5, 6]
  integer :: matrix_2x3(2, 3), matrix_3x2(3, 2)

  matrix_2x3 = reshape(flat, [2, 3], order=[2, 1])
  matrix_3x2 = reshape(flat, [3, 2], order=[2, 1])

  print '(3(I0,1X))', matrix_2x3(1, :)
  print '(3(I0,1X))', matrix_2x3(2, :)
  print '(2(I0,1X))', matrix_3x2(1, :)
  print '(2(I0,1X))', matrix_3x2(2, :)
  print '(2(I0,1X))', matrix_3x2(3, :)
end program reshape_demo
