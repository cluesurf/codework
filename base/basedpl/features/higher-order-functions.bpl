⍝ Pass a unary function as an operand and apply it twice
apply_twice ← {
  fn ← ⍺
  fn (fn ⍵)
}

result ← { ⍵ + 3ₓ } apply_twice 4ₓ
•print result  ⍝ 10
