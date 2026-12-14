def pioneer : String × Nat :=
  ("Ada", 1843)

def name : String := pioneer.1
def year : Nat := pioneer.2

theorem tupleParts : name = "Ada" ∧ year = 1843 :=
  ⟨rfl, rfl⟩
