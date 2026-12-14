-- `@&` borrows the array without incrementing its reference count;
-- after the borrow finishes, `Array.push` mutates the uniquely owned buffer in place with no GC.
def sumSlice (items : @& Array Nat) : Nat :=
  items.foldl (· + ·) 0

def demo : Nat × Nat :=
  let owned : Array Nat := #[2, 4, 6]
  let total := sumSlice owned
  let grown := owned.push 8
  (total, grown.size)
