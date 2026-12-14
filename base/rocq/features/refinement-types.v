From Coq Require Import ZArith.
Open Scope Z_scope.

Definition NonZero : Type := { x : Z | x <> 0 }.

Definition divide (n : Z) (d : NonZero) : Z :=
  Z.div n (proj1_sig d).

Definition four_nonzero : NonZero :=
  exist (fun x => x <> 0) 4 ltac:(discriminate).

Example safe_divide : divide 20 four_nonzero = 5 := eq_refl.

Fail Definition zero_nonzero : NonZero :=
  exist (fun x => x <> 0) 0 ltac:(discriminate).
