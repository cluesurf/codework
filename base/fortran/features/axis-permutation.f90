program axis_permutation
  implicit none
  integer :: cube(2, 3, 2), permuted(3, 2, 2), matrix(2, 3), transposed(3, 2)
  integer :: i, j, k
  logical :: matches

  cube = reshape([(i, i = 1, 12)], [2, 3, 2], order=[3, 2, 1])
  permuted = reshape(cube, [3, 2, 2], order=[2, 1, 3])
  matches = all([(((permuted(j, i, k) == cube(i, j, k), k = 1, 2), j = 1, 3), i = 1, 2)])

  matrix = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
  transposed = transpose(matrix)

  print '(3(I0,1X),L1)', shape(permuted), matches
  print '(2(I0,1X))', transposed(1, :)
  print '(2(I0,1X))', transposed(2, :)
  print '(2(I0,1X))', transposed(3, :)
end program axis_permutation
