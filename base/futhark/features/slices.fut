def sum_middle (items: [5]i64) : i64 =
  let middle = items[1:4]
  in reduce (+) 0 middle

entry main : i64 =
  sum_middle [10, 20, 30, 40, 50]
