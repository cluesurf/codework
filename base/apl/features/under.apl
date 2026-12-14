⍝ Structural At (@) modifies selected positions and returns the reconstructed array.
⎕IO ← 1
items ← 10 20 30 40

r1 ← (1∘+)@(1 2) ⊢ items         ⍝ 11 21 30 40
r2 ← (2∘×)@(1 3) ⊢ 1 2 3 4       ⍝ 2 2 6 4
ok ← (r1 ≡ 11 21 30 40) ∧ (r2 ≡ 2 2 6 4)
