⍝ Inner product (f.g) generalizes matrix multiplication to any scalar pair.
A ← 2 2 ⍴ 1 2 3 4
B ← 2 2 ⍴ 5 6 7 8
standard ← A +.× B     ⍝ 2 2 ⍴ 19 22 43 50

T1 ← 2 2 ⍴ 0 3 2 0
T2 ← 2 2 ⍴ 1 4 5 2
tropical ← T1 ⌊.+ T2   ⍝ 2 2 ⍴ 1 4 3 2
