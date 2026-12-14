⍝ Inline guarded expression selects the temperature tier directly
temp ← 22ₓ
tier ← {
  ⍵ ≥ 30ₓ : "hot"
  ⍵ ≥ 15ₓ : "mild"
  "cold"
} temp

•print tier  ⍝ "mild"
