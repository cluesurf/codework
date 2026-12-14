⍝ Compose square after increment using atop (∘)
increment ← 1ₓ + ⊢
square ← ×˜
inc_then_square ← square ∘ increment

•print inc_then_square 4ₓ  ⍝ 25
