From Coq Require Import ZArith.
Open Scope Z_scope.

Inductive IntList : Type :=
| Empty : IntList
| Cons : Z -> IntList -> IntList.

Fixpoint sum_list (xs : IntList) : Z :=
  match xs with
  | Empty => 0
  | Cons head tail => head + sum_list tail
  end.

Example sum_three :
  sum_list (Cons 1 (Cons 2 (Cons 3 Empty))) = 6 := eq_refl.
Example sum_empty : sum_list Empty = 0 := eq_refl.
