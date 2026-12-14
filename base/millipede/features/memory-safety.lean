mp def sumSlice (buf : Array UInt64) (len : UInt64) requires len <= buf.size.toUInt64 : UInt64 := do
  let mut total : UInt64 := 0
  for i in 0...<len.toNat do
    total := total +% buf[i]!
  return total

mp def borrowThenMutate : UInt64 := do
  let mut values : Array UInt64 := #[10, 20, 30]
  let before := sumSlice values 3
  -- Borrow ends before owned mutation; zero garbage collection
  values := values.set! 0 40
  return before +% values[0]!
