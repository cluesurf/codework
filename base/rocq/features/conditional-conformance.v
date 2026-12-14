Inductive Box (T : Type) : Type :=
| MkBox : T -> Box T.

Arguments MkBox {T} _.

Inductive Opaque : Type :=
| MkOpaque : Opaque.

Class Equatable (A : Type) := {
  eqb : A -> A -> bool
}.

Instance nat_equatable : Equatable nat := {
  eqb := Nat.eqb
}.

(* `Box T` conforms to `Equatable` only when `T` itself conforms. *)
Instance box_equatable {T : Type} `{Equatable T} : Equatable (Box T) := {
  eqb := fun '(MkBox a) '(MkBox b) => eqb a b
}.

Example box_equal : eqb (MkBox 5) (MkBox 5) = true := eq_refl.
Example box_diff : eqb (MkBox 5) (MkBox 6) = false := eq_refl.

Fail Definition opaque_eq : bool := eqb (MkBox MkOpaque) (MkBox MkOpaque).
