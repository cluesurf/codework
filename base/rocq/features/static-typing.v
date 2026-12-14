From Coq Require Import ZArith.
Open Scope Z_scope.

Definition line_total (unit_price quantity : Z) : Z :=
  unit_price * quantity.

Example total_check : line_total 15 3 = 45 := eq_refl.

Fail Check line_total 15 true.
