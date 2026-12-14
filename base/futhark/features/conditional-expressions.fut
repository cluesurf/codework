def classify (temperature: i64) : []u8 =
  let tier =
    if temperature >= 30 then "hot"
    else if temperature >= 15 then "mild"
    else "cold"
  in tier

entry main : ([]u8, []u8, []u8) =
  (classify 32, classify 20, classify 5)
