program array_broadcasting
  implicit none
  integer :: matrix(2, 2), bias(2), shifted(2, 2)

  matrix = reshape([1, 2, 3, 4], [2, 2], order=[2, 1])
  bias = [10, 20]
  shifted = matrix + spread(bias, dim=1, ncopies=size(matrix, 1))

  print '(2(I0,1X))', shifted(1, :)
  print '(2(I0,1X))', shifted(2, :)
end program array_broadcasting
