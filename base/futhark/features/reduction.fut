def reduce_rows [m] [n] (matrix: [m][n]i64) : [m]i64 =
  map (reduce (+) 0) matrix

def reduce_all [m] [n] (matrix: [m][n]i64) : i64 =
  reduce (+) 0 (flatten matrix)

entry main : ([2]i64, i64) =
  let matrix : [2][3]i64 = [[1, 2, 3], [4, 5, 6]]
  in (reduce_rows matrix, reduce_all matrix)
