module [divides]

# Roc uses built-in infix operators (`%`, `==`) and the infix pipe (`|>`)
# to pass a left operand directly into a named function.
divides : I64, I64 -> Bool
divides = |a, b|
    b % a == 0

expect (3 |> divides(12)) == Bool.true
expect (5 |> divides(12)) == Bool.false
