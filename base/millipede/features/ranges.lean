mp def sumEvenRange ensures result == 30 : UInt64 := do
  let mut total : UInt64 := 0
  for i in [2:11:2] do
    total := total +% i.toUInt64
  return total

#eval sumEvenRange -- 30
