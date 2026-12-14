# Explicit |inputs.outputs signatures are checked statically for functions and combinators.
AddOne ← |1.1 +1
ApplyTwice! ← |1.1 (^0 ^0)

Result ← ApplyTwice!AddOne 3
⍤ "expected 5" =5 Result

# A function pushing two items under |1.1 fails compilation with a signature mismatch:
# Bad ← |1.1 ⊃(+1|-1)
&p Result
