mp def packetFilter (header : Array UInt8) requires header.size >= 8 : UInt8 := do
  let mut checksum : UInt8 := 0
  -- Statically bounded 8-step loop is accepted; unbounded `while x != 0` is rejected
  for i in 0...<8 do
    checksum := checksum ^^^ header[i]!
  return checksum

#eval packetFilter #[1, 2, 3, 4, 5, 6, 7, 8]
