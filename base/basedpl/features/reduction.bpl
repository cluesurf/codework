⍝ Reduce with +/ along rows and across the flattened matrix
matrix ← [1ₓ 2ₓ 3ₓ ◇ 4ₓ 5ₓ 6ₓ]

row_sums ← +/⍠1 matrix
total ← +/ , matrix
•print [row_sums total]  ⍝ [[6 15] 21]
