⍝ Tacit composition of sum reduction (+/) and duplicate multiply (×˜)
sum_of_squares ← +/ ∘ (×˜)

•print sum_of_squares [1ₓ 2ₓ 3ₓ 4ₓ]  ⍝ 30
