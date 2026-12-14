code ← •load "./code.bpl"
args ← •host "args"
raw ← •nget (0⌷args)
nums ← 1⌷(•vfi raw)
res ← code.multiply_matrices nums
nl ← •ucs 10ₓ
_ ← "-" •nput ("size " , (⍬ ⍕ (0⌷res)) , nl)
_ ← "-" •nput ("trace " , (6 ⍕ (1⌷res)) , nl)
_ ← "-" •nput ("sum " , (6 ⍕ (2⌷res)) , nl)
_ ← "-" •nput ("corners " , (6 ⍕ (3⌷res)) , " " , (6 ⍕ (4⌷res)) , " " , (6 ⍕ (5⌷res)) , nl)
