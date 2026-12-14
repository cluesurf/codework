-- Negative slice strides (`a[::-1]`) index backward from `length a - 1` down
-- to `-1`, while direct negative subscripts are rejected by bounds checking.
def tail_pair [n] (items: [n]i64) : (i64, i64) =
  let reversed = items[::-1]
  in (reversed[0], reversed[1])

entry main : (i64, i64) =
  tail_pair [10, 20, 30, 40, 50]
