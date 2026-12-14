def maxNat (a b : Nat) : Nat :=
  if a >= b then a else b

-- Proof terms in `Prop` are verified by the kernel and completely erased during code extraction.
theorem maxGeLeft (a b : Nat) : maxNat a b ≥ a := by
  unfold maxNat
  split <;> omega

def extractedResult : Nat :=
  maxNat 3 8
