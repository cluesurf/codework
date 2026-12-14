# Do loop ⍢(body|condition) tests n > 1 before entering the body.
Halvings ← |1.1 ◌ ⍢(⊙(+1) ⌊÷2|>1 .) ⊙0

Four ← Halvings 16
Zero ← Halvings 1

⍤ "16 halves 4 times" =4 Four
⍤ "1 executes zero iterations" =0 Zero
&p [Four Zero]
