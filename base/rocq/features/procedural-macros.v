From Coq Require Import ZArith.
From Ltac2 Require Import Ltac2.
Open Scope Z_scope.

Record Point := MkPoint { px : Z; py : Z }.

(* Procedural Ltac2 metaprogramming inspects the goal context and emits field getters. *)
Ltac2 emit_getter (idx : int) :=
  match! goal with
  | [ h : Point |- Z ] =>
      let p := Control.hyp h in
      match Int.equal idx 0 with
      | true => exact (px $p)
      | false => exact (py $p)
      end
  end.

Definition get_x (p : Point) : Z := ltac2:(emit_getter 0).
Definition get_y (p : Point) : Z := ltac2:(emit_getter 1).

Example point_x : get_x (MkPoint 3 8) = 3 := eq_refl.
Example point_y : get_y (MkPoint 3 8) = 8 := eq_refl.
