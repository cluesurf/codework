From Coq Require Import ZArith.
Open Scope Z_scope.

Definition apply_to_ten (fn : Z -> Z) : Z :=
  fn 10.

(* Parameter `x` gets type `Z` pushed inward from `apply_to_ten`. *)
Example bidir_inc : apply_to_ten (fun x => x + 1) = 11 := eq_refl.
Example bidir_double : apply_to_ten (fun x => x * 2) = 20 := eq_refl.
