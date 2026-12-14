-- Unsafe operations require an explicit `unsafe` boundary and cannot be called from safe code.
unsafe def readUnchecked (items : Array Nat) (index : USize) : Nat :=
  items.uget index (unsafeCast (by decide : 0 < 1))

unsafe def demoUnsafe : Nat :=
  readUnchecked #[10, 20, 30] 2
-- Calling `readUnchecked` inside a normal `def` is rejected at compile time.
