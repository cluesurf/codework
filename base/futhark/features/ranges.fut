-- Futhark stepped ranges specify `start..second...stop` to set the stride.
def sum_even_range (start: i64) (stop: i64) (step: i64) : i64 =
  reduce (+) 0 (start..(start + step)...stop)

entry main : (i64, i64) =
  let literal_sum = reduce (+) 0 (2..4...10)
  in (literal_sum, sum_even_range 2 10 2)
