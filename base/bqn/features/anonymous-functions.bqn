# Anonymous block closures capture surrounding bindings by value
MakeAdder ← {
  step ← 𝕩
  { 𝕩 + step }
}

addFive ← MakeAdder 5
addTen  ← MakeAdder 10

⟨AddFive 7, AddTen 3⟩   # ⟨12, 13⟩
