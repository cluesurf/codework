⍝ Beside (∘) composes two monadic functions into a single derived function.
Increment ← {⍵ + 1}
Square ← {⍵ × ⍵}

IncThenSquare ← Square ∘ Increment
result ← IncThenSquare 4   ⍝ 25
