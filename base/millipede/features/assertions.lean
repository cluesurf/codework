mp def positiveRatio (numerator denominator : Int64) requires denominator > 0 : Int64 := do
  if !(denominator > 0) then
    panic! "assertion failed: denominator > 0"
  return numerator / denominator

#eval positiveRatio 42 6 -- 7
