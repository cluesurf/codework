From Coq Require Import ZArith.
Open Scope Z_scope.

(* `Empty_set` is Rocq's uninhabited bottom type in `Set`, eliminating into any type. *)
Definition fail_bottom (impossible : Empty_set) : Z :=
  match impossible with end.

Definition require_positive (n : Z) (proof_pos : 0 < n) : Z :=
  match Z_lt_dec 0 n with
  | left _ => n
  | right not_pos => match not_pos proof_pos with end
  end.

Example positive_eight :
  require_positive 8 ltac:(discriminate) = 8 := eq_refl.
