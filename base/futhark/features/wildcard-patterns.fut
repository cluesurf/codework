def middle 'a 'b 'c ((_, y, _): (a, b, c)) : b =
  y

entry main : (i64, [1]u8) =
  (middle (1i64, 42i64, 9i64), middle ("a", "b", "c"))
