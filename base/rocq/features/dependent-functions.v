Inductive Vec (A : Type) : nat -> Type :=
| Nil : Vec A 0
| Cons : forall n : nat, A -> Vec A n -> Vec A (S n).

Arguments Nil {A}.
Arguments Cons {A n} _ _.

Definition head {A : Type} {n : nat} (v : Vec A (S n)) : A :=
  match v in Vec _ len return (match len with 0 => unit | S _ => A end) with
  | Nil => tt
  | Cons x _ => x
  end.

Example head_nonempty : head (Cons 10 (Cons 20 Nil)) = 10 := eq_refl.

Fail Check head (@Nil nat).
