# Build cross-pair tables with the Table 1-modifier (⌜)
timesTable ← ⟨1, 2, 3⟩ ×⌜ ⟨10, 20, 30⟩   # 3x3 multiplication table
plusTable  ← ⟨1, 2⟩ +⌜ ⟨10, 20⟩          # [[11, 21], [12, 22]]
⟨timesTable, plusTable⟩
