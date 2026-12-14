Inductive Nest (T : Type) : Type :=
| Leaf : T -> Nest T
| Branch : Nest (T * T) -> Nest T.

Arguments Leaf {T} _.
Arguments Branch {T} _.

Fixpoint depth {T : Type} (tree : Nest T) : nat :=
  match tree with
  | Leaf _ => 0
  | Branch inner => S (depth inner)
  end.

Example depth_leaf : depth (Leaf 1) = 0 := eq_refl.
Example depth_nested :
  depth (Branch (Branch (Leaf ((1, 2), (3, 4))))) = 2 := eq_refl.
