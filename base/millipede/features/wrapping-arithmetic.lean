mp def wrapDemo : UInt8 × UInt8 := do
  let sum : UInt8 := (250 : UInt8) +% 10
  let diff : UInt8 := (2 : UInt8) -% 5
  return (sum, diff)

#eval wrapDemo -- (4, 253)
