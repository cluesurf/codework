From Coq Require Import String.
Open Scope string_scope.

Definition middle {A B C : Type} (triple : A * B * C) : B :=
  match triple with
  | (_, y, _) => y
  end.

Example middle_nat : middle (1, 42, 9) = 42 := eq_refl.
Example middle_str : middle ("a", "b", "c") = "b" := eq_refl.
