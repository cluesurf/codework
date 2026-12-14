inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

def filterPos : List Int → Σ n : Nat, Vec Int n
  | [] => ⟨0, .nil⟩
  | x :: xs =>
    let ⟨k, rest⟩ := filterPos xs
    if x > 0 then ⟨k + 1, .cons x rest⟩ else ⟨k, rest⟩

def positiveCount : Nat := (filterPos [-1, 4, 0, 7]).1
def emptyCount : Nat := (filterPos [-3]).1
