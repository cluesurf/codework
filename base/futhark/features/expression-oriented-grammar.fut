def parity (n: i64) : []u8 =
  let label =
    if n % 2 == 0 then "even" else "odd"
  in label

entry main : ([]u8, []u8) =
  (parity 4, parity 7)
