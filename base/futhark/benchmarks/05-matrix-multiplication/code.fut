def multiply_matrices [n] (a: [n][n]f64) (b: [n][n]f64) : (i64, f64, f64, f64, f64, f64) =
  if n == 0
  then (0i64, 0.0, 0.0, 0.0, 0.0, 0.0)
  else
    let bt = transpose b
    let c =
      map (\a_row ->
             map (\b_col ->
                    reduce (+) 0.0 (map2 (*) a_row b_col))
                 bt)
          a
    let trace = reduce (+) 0.0 (tabulate n (\i -> c[i, i]))
    let total = reduce (+) 0.0 (flatten c)
    let mid = n / 2
    in (n, trace, total, c[0, 0], c[mid, mid], c[n - 1, n - 1])
