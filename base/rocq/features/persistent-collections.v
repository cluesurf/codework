From Coq Require Import List.
Import ListNotations.

Definition derive_version (base : list nat) (item : nat) : list nat * list nat :=
  let next := base ++ [item] in
  (base, next).

Example structural_persistence :
  derive_version [1; 2; 3] 4 = ([1; 2; 3], [1; 2; 3; 4]) := eq_refl.
