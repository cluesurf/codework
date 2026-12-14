•import "code.bpl"

args ← •args
requested_depth ← { 0ₓ < ≢ ⍵ : •parse_int (0 ⌷ ⍵) ◇ 14ₓ } args
lines ← RunBinaryTrees requested_depth
•out¨ lines
