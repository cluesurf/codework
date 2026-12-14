From Coq Require Import List.
Import ListNotations.

CoInductive Stream (A : Type) : Type :=
| SCons : A -> Stream A -> Stream A.

Arguments SCons {A} _ _.

Definition stail {A : Type} (s : Stream A) : Stream A :=
  match s with
  | SCons _ rest => rest
  end.

CoFixpoint ones : Stream nat := SCons 1 ones.

Fixpoint take {A : Type} (n : nat) (s : Stream A) : list A :=
  match n, s with
  | 0, _ => nil
  | S k, SCons head rest => head :: take k rest
  end.

Example three_ones : take 3 ones = [1; 1; 1] := eq_refl.

(* Unguarded corecursive calls fail the productivity checker. *)
Fail CoFixpoint bad : Stream nat := stail bad.
