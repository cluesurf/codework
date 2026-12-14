⍝ Rank operator (+⍤1) broadcasts a 1D row vector across every row of a matrix.
mat ← 2 2 ⍴ 1 2 3 4
bias ← 10 20

result ← mat (+⍤1) bias
expected ← 2 2 ⍴ 11 22 13 24
ok ← result ≡ expected   ⍝ 1
