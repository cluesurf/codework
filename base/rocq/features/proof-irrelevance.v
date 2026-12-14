(* Propositions in Rocq's `SProp` enjoy definitional proof irrelevance. *)
Inductive Box (P : SProp) : Type :=
| box : P -> Box P.

Definition irrel_box (P : SProp) (p1 p2 : P) : box P p1 = box P p2 :=
  eq_refl.

Definition irrel_function (P : SProp) (f : P -> nat) (p1 p2 : P) : f p1 = f p2 :=
  eq_refl.
