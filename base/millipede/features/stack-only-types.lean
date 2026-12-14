structure ByteCursor where
  bytes : Array UInt8
  offset : UInt64

-- Millipede allocates all values strictly on the stack with zero heap allocation
mp def readSecond : UInt8 := do
  let mut cursor : ByteCursor := { bytes := #[1, 2, 3], offset := 0 }
  cursor := { cursor with offset := cursor.offset +% 1 }
  return cursor.bytes[cursor.offset.toNat]!

#eval readSecond -- 2
