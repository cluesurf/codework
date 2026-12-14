def middle : α × β × γ → β
  | (_, y, _) => y

def middleNumber : Nat := middle (1, 42, 9)
def middleText : String := middle ("a", "b", "c")

theorem middleChecks : middleNumber = 42 ∧ middleText = "b" :=
  ⟨rfl, rfl⟩
