# Define sum of squares tacitly without naming the input parameter
Square       ← ×˜
SumOfSquares ← +´∘(Square¨)

first  ← SumOfSquares ⟨1, 2, 3, 4⟩   # 30
second ← SumOfSquares ⟨3, 4⟩         # 25
⟨first, second⟩
