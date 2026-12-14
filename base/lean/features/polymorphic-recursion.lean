inductive Nest : Type → Type 1 where
  | leaf : {α : Type} → α → Nest α
  | branch : {α : Type} → Nest (α × α) → Nest α

def depth {α : Type} : Nest α → Nat
  | .leaf _ => 0
  | .branch inner => 1 + depth inner

def flatDepth : Nat := depth (.leaf (1 : Nat))
def nestedDepth : Nat := depth (.branch (.branch (.leaf ((1, 2), (3, 4)))))

theorem depthResults : flatDepth = 0 ∧ nestedDepth = 2 :=
  ⟨rfl, rfl⟩
