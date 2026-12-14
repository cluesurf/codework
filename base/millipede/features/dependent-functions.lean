inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

def head {α : Type} {n : Nat} : Vec α (n + 1) → α
  | .cons x _ => x

def pairVec : Vec Nat 2 := .cons 10 (.cons 20 .nil)
#eval head pairVec -- 10; `head Vec.nil` is rejected statically
