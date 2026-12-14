From Coq Require Import ZArith.
Open Scope Z_scope.

(* `?[hole]` opens an existential typed hole whose goal context lists `f` and `x`. *)
Definition apply_twice (f : Z -> Z) (x : Z) : Z.
Proof.
  refine (f ?[hole]).
  [hole]: exact (f x).
Defined.

Example twice_check : apply_twice (fun n => n + 3) 4 = 10 := eq_refl.
