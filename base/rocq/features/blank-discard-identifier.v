From Coq Require Import String.
Open Scope string_scope.

Definition second_value {A B : Type} (pair : A * B) : B :=
  let '(_, second) := pair in
  second.

Example second_nat : second_value (10, 42) = 42 := eq_refl.
Example second_str : second_value ("skip", "keep") = "keep" := eq_refl.
