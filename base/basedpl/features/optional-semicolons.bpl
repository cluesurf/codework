⍝ Newlines terminate statements without requiring ◇ separators
sum_pair ← {
  left ← ⍺ + 1ₓ
  right ← ⍵ + 1ₓ
  left + right
}

•print 4ₓ sum_pair 9ₓ  ⍝ 15
