⍝ Inverse modifier ⍣¯1 derives ((f - 32) ÷ 1.8) automatically
c_to_f ← 32.0 + 1.8 × ⊢
f_to_c ← c_to_f ⍣¯1

•print f_to_c 212.0  ⍝ 100.0
