mp def sumPositive : Int64 := do
  let items : Array Int64 := #[3, -1, 4, -2, 5]
  let mut total : Int64 := 0
  for item in items do
    if item < 0 then
      continue
    total := total + item
  return total

#eval sumPositive -- 12
