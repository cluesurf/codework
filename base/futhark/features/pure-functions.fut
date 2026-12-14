-- Every Futhark function is pure by construction: console I/O and mutable
-- global state do not exist anywhere in the language.
def square_sum (a: i64) (b: i64) : i64 =
  a * a + b * b

entry main : i64 =
  square_sum 3 4
