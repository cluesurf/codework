entry main : ([5]i64, [4]i64) =
  let prefix_sums = scan (+) 0 [3, 1, 4, 1, 5]
  let prefix_products = scan (*) 1 [1, 2, 3, 4]
  in (prefix_sums, prefix_products)
