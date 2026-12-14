⍝ Greek letters work directly as standard identifiers
circle_area ← {
  π ← 3.14159
  δ ← ⍵ × ⍵
  π × δ
}

•print circle_area 2.5  ⍝ 19.6349375
