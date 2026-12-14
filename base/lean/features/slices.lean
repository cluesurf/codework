def sumMiddleSlice (items : Array Nat) : Nat := Id.run do
  let slice : Subarray Nat := items[1:4]
  let mut total := 0
  for value in slice do
    total := total + value
  return total

def total : Nat :=
  sumMiddleSlice #[10, 20, 30, 40, 50]
