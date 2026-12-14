From Coq Require Import String.
Open Scope string_scope.

Record Point := MkPoint { px : nat; py : nat }.

Definition unpack_all (pt : Point) (entry : string * nat) : nat * nat * string * nat :=
  let '{| px := x; py := y |} := pt in
  let '(name, score) := entry in
  (x, y, name, score).

Example unpacked :
  unpack_all (MkPoint 3 4) ("Ada", 42) = (3, 4, "Ada", 42) := eq_refl.
