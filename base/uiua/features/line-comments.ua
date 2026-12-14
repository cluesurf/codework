# Multiply an integer input by two using a full-line comment header.
DoubleValue ← |1.1 (
  ×2 # multiply the top stack value by 2
)

Pos ← DoubleValue 6  # trailing comment: yields 12
Neg ← DoubleValue ¯3 # trailing comment: yields ¯6
⍤ "expected 12" =12 Pos
⍤ "expected ¯6" =¯6 Neg
&p [Pos Neg]
