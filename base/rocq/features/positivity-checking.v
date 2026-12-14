(* Strictly positive recursive occurrences are accepted. *)
Inductive Tree : Type :=
| Node : list Tree -> Tree.

Definition leaf : Tree := Node nil.
Definition branch : Tree := Node (cons leaf nil).

(* Negative self-reference breaks logical consistency and is rejected. *)
Fail Inductive Bad : Type :=
| Wrap : (Bad -> bool) -> Bad.
