Inductive Vec (A : Type) : nat -> Type :=
| Nil : Vec A 0
| Cons : forall n : nat, A -> Vec A n -> Vec A (S n).

Arguments Nil {A}.
Arguments Cons {A n} _ _.

Definition safe_head {A : Type} {k : nat} (v : Vec A (S k)) : A :=
  match v in Vec _ len return (match len with 0 => unit | S _ => A end) with
  | Nil => tt
  | Cons x _ => x
  end.

Example head_ten : safe_head (Cons 10 Nil) = 10 := eq_refl.

Fail Check safe_head (@Nil nat).
