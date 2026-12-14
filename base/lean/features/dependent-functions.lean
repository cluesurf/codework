inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

def Vec.head : Vec α (n + 1) → α
  | .cons x _ => x

def sample : Vec Nat 2 :=
  .cons 10 (.cons 20 .nil)

def firstElement : Nat :=
  sample.head
