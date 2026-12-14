From Coq Require Import QArith.
Open Scope Q_scope.

Definition rational_sum : Q := Qred ((1#3) + (1#6)).
Definition rational_product : Q := Qred ((2#3) * (9#4)).

Example sum_is_half : rational_sum = (1#2) := eq_refl.
Example product_is_three_halves : rational_product = (3#2) := eq_refl.
