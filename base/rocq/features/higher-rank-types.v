From Coq Require Import List String.
Import ListNotations.
Open Scope string_scope.

Definition apply_to_both
  (transform : forall A : Type, list A -> nat)
  (numbers : list nat)
  (words : list string) : nat * nat :=
  (transform nat numbers, transform string words).

Definition int_only_length (xs : list nat) : nat := List.length xs.

Example both_lengths :
  apply_to_both (@List.length) [1; 2; 3] ["a"; "b"] = (3, 2) := eq_refl.

Fail Check apply_to_both int_only_length [1] ["a"].
