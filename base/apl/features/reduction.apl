⍝ Reduce (+/) folds along the trailing axis; ravel (,) collapses all elements.
mat ← 2 3 ⍴ 1 2 3 4 5 6

rowSums ← +/ mat        ⍝ 6 15
totalSum ← +/ , mat     ⍝ 21
ok ← (rowSums ≡ 6 15) ∧ (totalSum = 21)
