theorem addZero (n : Nat) : n + 0 = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    exact congrArg Nat.succ ih
