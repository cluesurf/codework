⍝ Monadic operators (/ reduce) sit in postfix position after their function operand.
ComputeScaled ← {
  (a b c) ← ⍵
  ×/ (+/ a b) c
}

r1 ← ComputeScaled 3 4 5   ⍝ 35
r2 ← ComputeScaled 2 6 3   ⍝ 24
