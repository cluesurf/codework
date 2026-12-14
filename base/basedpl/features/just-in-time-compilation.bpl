⍝ Hot array reduction loop tiered up by the JIT runtime
sum_step ← { +/ (1ₓ + ι ⍵) }

warm ← sum_step¨ (5ₓ ρ 100000ₓ)
•print (0 ⌷ warm)  ⍝ 5000050000
