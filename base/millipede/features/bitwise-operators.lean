mp def bitwiseDemo : UInt8 × UInt8 × UInt8 × UInt8 := do
  let maskA : UInt8 := 0b1100
  let maskB : UInt8 := 0b1010
  let andVal := maskA &&& maskB
  let orVal := maskA ||| maskB
  let xorVal := maskA ^^^ maskB
  let notVal := (~~~maskA) &&& 0b1111
  return (andVal, orVal, xorVal, notVal)

#eval bitwiseDemo -- (8, 14, 6, 3)
