From Coq Require Import List.
Import ListNotations.

Definition read_at {A : Type} (nums : list A) (index : nat) : option A :=
  nth_error nums index.

Definition sample : list nat := [10; 20; 30].

Example valid_index : read_at sample 2 = Some 30 := eq_refl.
Example out_of_bounds : read_at sample 5 = None := eq_refl.
