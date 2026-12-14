⍝ Leading-axis broadcasting expands the 1D bias across every matrix row
matrix ← [1ₓ 2ₓ ◇ 3ₓ 4ₓ]
bias ← [10ₓ 20ₓ]

shifted ← matrix + bias
•print shifted  ⍝ [11 22 ◇ 13 24]
