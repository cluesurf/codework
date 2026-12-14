def second_value 'a 'b ((_, kept): (a, b)) : b =
  kept

entry main : (i64, [4]u8) =
  (second_value (10i64, 42i64), second_value ("skip", "keep"))
