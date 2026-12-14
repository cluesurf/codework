mp def sumPair (a : UInt64) (b : UInt64) : UInt64 := do
  let left := a +% 1
  let right := b +% 1
  return left +% right

#eval sumPair 4 5 -- 11
