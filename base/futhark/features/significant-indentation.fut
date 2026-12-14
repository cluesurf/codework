def classify_sign (n: i64) : []u8 =
  if n > 0 then
    "positive"
  else if n == 0 then
    "zero"
  else
    "negative"

entry main : ([]u8, []u8, []u8) =
  (classify_sign 5, classify_sign 0, classify_sign (-2))
