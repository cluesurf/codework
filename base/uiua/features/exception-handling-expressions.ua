# Try (⍣) is an expression returning either the parsed number or the fallback directly.
ParseOrDefault ← |2.1 ⍣(⊙◌ ⋕ | ⋅⋅∘)

Good ← ParseOrDefault "42" 0
Bad ← ParseOrDefault "bad" 0

⍤ "expected 42" =42 Good
⍤ "expected fallback 0" =0 Bad
&p [Good Bad]
