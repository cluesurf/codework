-- In Futhark, `**` is left-associative and prefix `-` binds tighter than `**`:
-- `2 ** 3 ** 2` evaluates as `(2 ** 3) ** 2 == 64`, while `2 ** (3 ** 2) == 512`,
-- and `-2 ** 2` evaluates as `(-2) ** 2 == 4`.
entry main : (i64, i64, i64, i64) =
  (2 ** (3 ** 2), 2 ** 3 ** 2, -2 ** 2, 3 ** 4)
