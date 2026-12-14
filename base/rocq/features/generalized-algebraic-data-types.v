From Coq Require Import ZArith.
Open Scope Z_scope.

Inductive Expr : Type -> Type :=
| IntLit : Z -> Expr Z
| BoolLit : bool -> Expr bool
| Add : Expr Z -> Expr Z -> Expr Z.

Fixpoint eval {T : Type} (e : Expr T) : T :=
  match e in Expr R return R with
  | IntLit n => n
  | BoolLit b => b
  | Add left right => eval left + eval right
  end.

Example eval_add : eval (Add (IntLit 2) (IntLit 5)) = 7 := eq_refl.
Example eval_bool : eval (BoolLit true) = true := eq_refl.
