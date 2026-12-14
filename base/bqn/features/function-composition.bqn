# Compose unary functions right-to-left with the Atop combinator ∘
Increment ← 1⊸+
Square    ← ×˜

SquareAfterInc ← Square∘Increment
SquareAfterInc 4   # 25
