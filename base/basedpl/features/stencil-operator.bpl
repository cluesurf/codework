⍝ Stencil ⌺ slides a 3-cell zero-padded window across the array
values ← [1ₓ 2ₓ 3ₓ 4ₓ 5ₓ]

window_sums ← { +/ ⍵ } ⌺ 3ₓ values
•print window_sums  ⍝ [3 6 9 12 9]
