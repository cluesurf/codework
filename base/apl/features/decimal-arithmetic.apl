⍝ Setting ⎕FR ← 1287 activates IEEE 754-2008 128-bit decimal floating-point.
DecimalDemo ← {
  ⎕FR ← 1287
  ⎕DCT ← 0
  exactSum ← (0.1 + 0.2) = 0.3   ⍝ 1
  total ← 19.99 × 3              ⍝ 59.97
  exactSum total
}

result ← DecimalDemo 0   ⍝ 1 59.97
