From Coq Require Import List String.
Import ListNotations.
Open Scope string_scope.

Inductive Node : Type :=
| MkNode : string -> list nat -> Node.

Fixpoint nat_list_eqb (xs ys : list nat) : bool :=
  match xs, ys with
  | nil, nil => true
  | x :: xt, y :: yt => andb (Nat.eqb x y) (nat_list_eqb xt yt)
  | _, _ => false
  end.

Definition node_eqb (a b : Node) : bool :=
  match a, b with
  | MkNode la xs, MkNode lb ys => andb (String.eqb la lb) (nat_list_eqb xs ys)
  end.

Example same_structure :
  node_eqb (MkNode "a" [1; 2]) (MkNode "a" [1; 2]) = true := eq_refl.
Example diff_structure :
  node_eqb (MkNode "a" [1; 2]) (MkNode "a" [1; 3]) = false := eq_refl.
Example propositional_eq :
  MkNode "a" [1; 2] = MkNode "a" [1; 2] := eq_refl.
