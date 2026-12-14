-- In Futhark, `/` rounds toward negative infinity (floor division),
-- while `//` rounds toward zero (truncating division).
entry main : (i64, i64, i64, i64) =
  (7 / 2, (-7) / 2, (-7) / (-2), (-7) // 2)
