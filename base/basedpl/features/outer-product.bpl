⍝ Outer product ⊗ × forms every cross-pair product into a 3x3 matrix
left ← [1ₓ 2ₓ 3ₓ]
right ← [10ₓ 20ₓ 30ₓ]

table ← left ⊗ × right
•print table  ⍝ [10 20 30 ◇ 20 40 60 ◇ 30 60 90]
