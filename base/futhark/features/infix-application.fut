def divides (a: i64) (b: i64) : bool =
  a != 0 && b % a == 0

entry main : (bool, bool) =
  (3 `divides` 12, 5 `divides` 12)
