# Reduce (/) folds along the leading axis; rows (≡) reduces each row and deshape (♭) reduces all.
Matrix ← [[1 2 3] [4 5 6]]

RowSums ← ≡/+ Matrix
Total ← /+ ♭ Matrix

⍤ "row sums should be [6 15]" ≍ [6 15] RowSums
⍤ "total sum should be 21" =21 Total
&p {RowSums Total}
