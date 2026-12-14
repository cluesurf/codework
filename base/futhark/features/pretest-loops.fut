def halvings (start: i64) : i64 =
  let (_, steps) =
    loop (n, steps) = (start, 0i64) while n > 1 do
      (n / 2, steps + 1)
  in steps

entry main : (i64, i64) =
  (halvings 16, halvings 1)
