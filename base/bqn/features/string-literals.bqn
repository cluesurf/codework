# BQN string literals double quotes to escape them and join @+10 for LF
lf ← @ + 10
greeting ← "Hello, ""world""" ∾ lf

charCount ← ≠ greeting       # 15
endsWithLf ← (¯1 ⊑ greeting) = lf   # 1 (true)
⟨greeting, charCount, endsWithLf⟩
