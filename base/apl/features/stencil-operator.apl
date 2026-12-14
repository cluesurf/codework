⍝ Stencil (⌺) slides a zero-padded 3-cell neighborhood across every element.
WindowSum ← {+/ ⍵}⌺3

r1 ← WindowSum 1 2 3 4 5   ⍝ 3 6 9 12 9
r2 ← WindowSum 10 20 30    ⍝ 30 60 50
ok ← (r1 ≡ 3 6 9 12 9) ∧ (r2 ≡ 30 60 50)
