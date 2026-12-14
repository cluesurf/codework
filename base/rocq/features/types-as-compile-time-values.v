From Coq Require Import ZArith.
Open Scope Z_scope.

Record HomogeneousPair (T : Type) := MkPair {
  first : T;
  second : T
}.

Arguments MkPair {T} _ _.
Arguments first {T} _.
Arguments second {T} _.

(* Ordinary function mapping a compile-time type `T` to a concrete record type. *)
Definition PairOf (T : Type) : Type := HomogeneousPair T.

Definition int_pair : PairOf Z := MkPair 4 9.
Definition bool_pair : PairOf bool := MkPair true false.

Example sum_int_pair : first int_pair + second int_pair = 13 := eq_refl.
Example first_bool_pair : first bool_pair = true := eq_refl.
