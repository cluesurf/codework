def sum_doubled =
  let numbers = [1, 2, 3]
  let doubled = map (* 2) numbers
  let total = reduce (+) 0 doubled
  in total

entry main =
  sum_doubled
