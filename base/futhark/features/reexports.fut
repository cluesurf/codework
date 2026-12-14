module math_internal = {
  def clamp (x: i64) (lo: i64) (hi: i64) : i64 =
    i64.max lo (i64.min hi x)
}

module prelude = {
  open math_internal
}

entry main : (i64, i64) =
  (prelude.clamp 15 0 10, prelude.clamp (-2) 0 10)
