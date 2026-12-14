# Compute inclusive prefix totals and products with the Scan 1-modifier (`)
runningSum  ← +` ⟨3, 1, 4, 1, 5⟩   # ⟨3, 4, 8, 9, 14⟩
runningProd ← ×` ⟨1, 2, 3, 4⟩      # ⟨1, 2, 6, 24⟩
⟨runningSum, runningProd⟩
