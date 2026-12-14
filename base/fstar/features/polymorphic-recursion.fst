module PolymorphicRecursion

type nest (a : Type0) =
  | Leaf : a -> nest a
  | Branch : nest (a & a) -> nest a

let rec depth (#a : Type0) (tree : nest a) : Tot nat (decreases tree) =
  match tree with
  | Leaf _ -> 0
  | Branch inner -> 1 + depth #(a & a) inner

let nested : nest int = Branch (Branch (Leaf ((1, 2), (3, 4))))

let verify_depth () : Lemma (depth (Leaf 1) == 0 /\ depth nested == 2) = ()
