-- Doubles an unsigned 64-bit integer without overflow checks
mp def doubleValue (n : UInt64) : UInt64 :=
  n * 2 -- multiply the input by 2

#eval doubleValue 21 -- 42
