-- Multiply the given integer by two.
def double_value (n: i64) : i64 =
  n * 2 -- return twice the input value

entry main : (i64, i64) =
  (double_value 6, double_value (-3))
