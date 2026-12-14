def incremented : List Int :=
  [1, 2, 3].map (· + 1)

def difference : Int :=
  (· - ·) 10 4

theorem placeholderResults : incremented = [2, 3, 4] ∧ difference = 6 :=
  ⟨rfl, rfl⟩
