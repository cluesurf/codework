entry main : ([2][3]i64, [3][2]i64) =
  let flat : [6]i64 = [1, 2, 3, 4, 5, 6]
  let matrix_2x3 : [2][3]i64 = unflatten flat
  let matrix_3x2 : [3][2]i64 = unflatten flat
  in (matrix_2x3, matrix_3x2)
