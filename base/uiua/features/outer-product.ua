# Table (⊞) applies a dyadic function to every cross pair of elements.
MultTable ← ⊞× [1 2 3] [10 20 30]
AddTable ← ⊞+ [1 2] [10 20]

ExpectedMult ← [[10 20 30] [20 40 60] [30 60 90]]
ExpectedAdd ← [[11 21] [12 22]]
⍤ "unexpected 3x3 multiplication table" ≍ ExpectedMult MultTable
⍤ "unexpected 2x2 addition table" ≍ ExpectedAdd AddTable
&p {MultTable AddTable}
