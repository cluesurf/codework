⍝ add_base closes over outer base = 10, ignoring caller's local base = 100
base ← 10ₓ
add_base ← { ⍵ + base }

caller ← {
  base ← 100ₓ
  add_base 5ₓ
}

•print caller 0ₓ  ⍝ 15
