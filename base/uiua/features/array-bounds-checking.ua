# Pick (⊡) checks array bounds at runtime and traps on out-of-range indices.
ReadAt ← |2.1 ⊡ ∶

Nums ← [10 20 30]
Valid ← ReadAt Nums 2
OutOfBounds ← ⍣(ReadAt Nums 5 | "bounds error")

⍤ "index 2 should return 30" =30 Valid
⍤ "index 5 should trap" ≍ "bounds error" OutOfBounds
&p {Valid OutOfBounds}
