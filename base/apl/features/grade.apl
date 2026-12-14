⍝ Grade Up (⍋) returns the sorting permutation to reorder parallel arrays together.
⎕IO ← 0
scores ← 30 10 20
names ← 'C' 'A' 'B'

order ← ⍋ scores              ⍝ 1 2 0
sortedScores ← scores[order]  ⍝ 10 20 30
sortedNames ← names[order]    ⍝ 'A' 'B' 'C'
