module [parity]

parity : I64 -> Str
parity = |n|
    label =
        if n % 2 == 0 then
            "even"
        else
            "odd"
    label

expect parity(4) == "even"
expect parity(7) == "odd"
