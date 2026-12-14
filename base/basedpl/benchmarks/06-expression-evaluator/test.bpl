•import "code.bpl"

args ← •args
lines ← •str.lines (•file.read_text (0 ⌷ args))

{
  trimmed ← •str.trim ⍵
  (0ₓ < ≢ trimmed) ∧ (~ ("#" ≡ (1 ↑ trimmed))) : •out (EvaluateLine trimmed)
}¨ lines
