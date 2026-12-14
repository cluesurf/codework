# Non-ASCII Greek identifiers Π and Δ are lexed as ordinary bindings.
Π ← 3.14159
Δ ← |1.1 ×.
CircleArea ← |1.1 × Π Δ

AreaTwo ← CircleArea 2
AreaOne ← CircleArea 1
⍤ "expected 12.56636" <1e-9 ⌵ -12.56636 AreaTwo
⍤ "expected 3.14159" <1e-9 ⌵ -3.14159 AreaOne
&p [AreaTwo AreaOne]
