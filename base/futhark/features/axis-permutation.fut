-- `transpose` permutes the two outermost dimensions in O(1) index space,
-- mapping shape (2, 3, 2) under axis order [1, 0, 2] to shape (3, 2, 2).
def permute_102 [a] [b] [c] 't (cube: [a][b][c]t) : [b][a][c]t =
  transpose cube

entry main : ([3][2][2]i64, [3][2]i64) =
  let cube : [2][3][2]i64 =
    tabulate_3d 2 3 2 (\i j k -> i * 6 + j * 2 + k + 1)
  let matrix : [2][3]i64 = [[1, 2, 3], [4, 5, 6]]
  in (permute_102 cube, transpose matrix)
