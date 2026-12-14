def sum_squares (start: i64) (stop: i64) : i64 =
  let count = i64.max 0 (stop - start + 1)
  in loop total = 0i64 for offset < count do
    let i = start + offset
    in total + i * i

entry main : (i64, i64) =
  (sum_squares 1 5, sum_squares 1 3)
