mp def sumSquares ensures result == 55 : UInt64 := do
  let mut total : UInt64 := 0
  for i in 1...<6 do
    let n : UInt64 := i.toUInt64
    total := total +% (n * n)
  return total

#eval sumSquares -- 55
