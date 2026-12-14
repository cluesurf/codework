From Coq Require Import ZArith.
Open Scope Z_scope.

Definition one_million : Z := 1_000_000.

Example digit_separator_value : Z.eqb one_million 1000000 = true := eq_refl.
