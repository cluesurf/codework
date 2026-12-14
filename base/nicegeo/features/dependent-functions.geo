inductive Vec (A : Type) : Nat -> Type
| nil  : Vec A 0
| cons : (n : Nat) -> A -> Vec A n -> Vec A (suc n)

def head (A : Type) (n : Nat) (xs : Vec A (suc n)) : A :=
  match xs with
  | cons _ x _ => x
  end

#eval head Int 1 (cons 1 10 (cons 0 20 nil))
