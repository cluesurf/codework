-- Data-parallel `map` declares iteration independence for GPU and multicore execution.
def parallel_square [n] (xs: [n]i64) : [n]i64 =
  map (\x -> x * x) xs

entry main : ([6]i64, [0]i64) =
  let empty : [0]i64 = []
  in (parallel_square [1, 2, 3, 4, 5, 6], parallel_square empty)
