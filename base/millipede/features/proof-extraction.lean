mp def maxNat (a : UInt64) (b : UInt64) : UInt64 :=
  if a >= b then a else b

theorem max_ge_left (a b : UInt64) : maxNat a b >= a := by
  unfold maxNat
  split
  · exact Nat.le_refl _
  · omega

-- Compilation emits only `maxNat` machine code with all `Prop` proofs erased
