program reduction
  implicit none
  integer :: matrix(2, 3), row_sums(2), total

  matrix = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
  row_sums = sum(matrix, dim=2)
  total = sum(matrix)

  print '(2(I0,1X))', row_sums
  print '(I0)', total
end program reduction
