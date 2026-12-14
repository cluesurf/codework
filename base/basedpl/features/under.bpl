⍝ Under combinator (⌾) increments the first 2 items and reconstructs the rest
inc_first_two ← (1ₓ + ⊢) ⌾ (2ₓ ↑ ⊢)

•print inc_first_two [10ₓ 20ₓ 30ₓ 40ₓ]  ⍝ [11 21 30 40]
