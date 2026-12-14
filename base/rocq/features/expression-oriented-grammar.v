From Coq Require Import ZArith String.
Open Scope Z_scope.

Definition parity (n : Z) : string :=
  let label := if Z.even n then "even"%string else "odd"%string in
  label.

Example parity_even : parity 4 = "even"%string := eq_refl.
Example parity_odd : parity 7 = "odd"%string := eq_refl.
