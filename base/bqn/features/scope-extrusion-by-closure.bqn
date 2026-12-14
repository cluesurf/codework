# Captured local bindings outlive the enclosing function frame
MakeAdder ← {
  offset ← 𝕩
  { 𝕩 + offset }
}

# Bind returned functions as subjects, then invoke them in function role (uppercase)
addSeven ← MakeAdder 7
addTen   ← MakeAdder 10

⟨AddSeven 5, AddTen 5⟩   # ⟨12, 15⟩
