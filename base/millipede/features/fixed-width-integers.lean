mp def integerSizes : UInt64 × UInt64 × UInt64 := do
  let small : Int8 := 127
  let port : UInt16 := 65535
  let counter : Int64 := 1000000000000
  let _ := (small, port, counter)
  return (1, 2, 8)

#eval integerSizes -- (1, 2, 8) bytes for Int8, UInt16, Int64
