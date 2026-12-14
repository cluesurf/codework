code ← •load "./code.bpl"
args ← •host "args"
parse_int ← { ⌊ₓ (0⌷(1⌷(•vfi ω))) }
requested_depth ← { (0ₓ < ≢ω) ? parse_int (0⌷ω) ; 14ₓ } args
lines ← code.run_binary_trees requested_depth
nl ← •ucs 10ₓ
_ ← { "-" •nput (ω , nl) }¨ lines
