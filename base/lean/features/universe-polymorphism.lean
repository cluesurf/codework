def polyId.{u} {α : Type u} (value : α) : α :=
  value

def atLevelZero : Nat := polyId 42
def atLevelOne : Type 0 := polyId Nat

theorem levelChecks : atLevelZero = 42 ∧ atLevelOne = Nat :=
  ⟨rfl, rfl⟩
