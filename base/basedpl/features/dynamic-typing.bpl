⍝ Values carry runtime type tags so a binding can hold any type
run_dynamic ← {
  slot ← 10ₓ
  added ← slot + 5ₓ
  slot ↩ "ten"
  length ← ≢ slot
  [added length]
}

•print run_dynamic 0ₓ  ⍝ [15 3]
