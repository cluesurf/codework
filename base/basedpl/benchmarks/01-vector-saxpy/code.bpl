⍝ 01-vector-saxpy in BasedPL: y ← (alpha × x) + y with explicit bounds slice

VectorSaxpy ← {
  alpha ← 0 ⌷ ⍵
  input_x ← 1 ⌷ ⍵
  input_y ← 2 ⌷ ⍵
  count ← (≢ input_x) ⌊ (≢ input_y)
  (alpha × (count ↑ input_x)) + (count ↑ input_y)
}
