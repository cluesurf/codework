⍝ Prefix monadic operators reduce operands right-to-left without precedence ambiguity
compute_scaled ← {
  a ← 0 ⌷ ⍵
  b ← 1 ⌷ ⍵
  c ← 2 ⌷ ⍵
  ×/ [(+/ [a b]) c]
}

•print compute_scaled [3ₓ 4ₓ 5ₓ]  ⍝ 35
