Definition sum_pair (pair : nat * nat) : nat :=
  let '(x, y) := pair in
  x + y.

Example pair_sum : sum_pair (2, 5) = 7 := eq_refl.

(* `let` destructuring rejects multi-constructor refutable patterns statically. *)
Fail Definition unpack_some (opt : option nat) : nat :=
  let 'Some v := opt in
  v.
