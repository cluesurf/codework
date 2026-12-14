From Coq Require Import List.
Import ListNotations.

(* Both sides reduce to identical normal forms during conversion checking. *)
Definition arithmetic_def_eq : 2 + 3 = 5 :=
  eq_refl.

Definition append_def_eq : [1; 2] ++ [3] = [1; 2; 3] :=
  eq_refl.
