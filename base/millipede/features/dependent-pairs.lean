inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

def filterPos : {n : Nat} → Vec Int n → (k : Nat) × Vec Int k
  | _, .nil => ⟨0, .nil⟩
  | _, .cons x xs =>
    let ⟨k, rest⟩ := filterPos xs
    if x > 0 then ⟨k + 1, .cons x rest⟩ else ⟨k, rest⟩
