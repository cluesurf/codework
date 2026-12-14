⍝ Store functions as array elements and apply each in sequence
add_one ← { ⍵ + 1ₓ }
square ← { ⍵ × ⍵ }
ops ← [add_one square]

apply_all ← {
  acc ← ⍵
  f0 ← 0 ⌷ ⍺
  f1 ← 1 ⌷ ⍺
  f1 (f0 acc)
}

•print ops apply_all 3ₓ  ⍝ 16
