⍝ Double-quoted string literal with escaped quotes and trailing newline
greeting ← "Hello, \"world\"\n"

len ← ≢ greeting
ends_with_lf ← 10ₓ = ¯1 ⌷ •str.bytes greeting
•print [len ends_with_lf]  ⍝ [15 1]
