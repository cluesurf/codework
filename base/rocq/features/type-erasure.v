From Coq Require Import String Extraction.
Open Scope string_scope.

Inductive Box (A : Type) : Type :=
| MkBox : A -> Box A.

Arguments MkBox {A} _.

Definition int_box : Box nat := MkBox 1.
Definition str_box : Box string := MkBox "a".

Definition box_tag {A : Type} (b : Box A) : nat :=
  match b with
  | MkBox _ => 1
  end.

(* Type parameters are checked statically and erased during extraction to OCaml. *)
Example same_runtime_box :
  Nat.eqb (box_tag int_box) (box_tag str_box) = true := eq_refl.

Extraction Language OCaml.
Extraction Box.
