From Coq Require Import ZArith.
Open Scope Z_scope.

Module Stats.
  Definition min_val (a b : Z) : Z := Z.min a b.
  Definition max_val (a b : Z) : Z := Z.max a b.
  Definition abs_val (a : Z) : Z := Z.abs a.
End Stats.

Import Stats (min_val, max_val).

Example min_ok : min_val 3 7 = 3 := eq_refl.
Example max_ok : max_val 3 7 = 7 := eq_refl.

Fail Check abs_val (-3).
