theorem add_zero (n : Nat) : n + 0 = n
proof
  induction n with
  | zero => refl
  | suc k ih =>
      rewrite ih
      refl
qed
