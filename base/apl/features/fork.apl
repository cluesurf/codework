⍝ Tacit 3-tine fork (+/ ÷ ≢) passes the input to both outer tines and divides.
Avg ← +/ ÷ ≢

r1 ← Avg 2 4 6 8     ⍝ 5
r2 ← Avg 10 20 30    ⍝ 20
ok ← (r1 = 5) ∧ (r2 = 20)
