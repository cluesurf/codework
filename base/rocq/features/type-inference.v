From Coq Require Import List.
Import ListNotations.

Definition doubled_sum :=
  let numbers := [1; 2; 3] in
  let doubled := map (fun x => x * 2) numbers in
  fold_left Nat.add doubled 0.

Example inferred_sum : doubled_sum = 12 := eq_refl.
