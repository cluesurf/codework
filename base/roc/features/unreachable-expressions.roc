module [parity_label]

parity_label : I64 -> Str
parity_label = |n|
    when Num.abs(n) % 2 is
        0 -> "even"
        1 -> "odd"
        _ -> crash "unreachable: remainder modulo 2 is always 0 or 1"

expect parity_label(4) == "even"
expect parity_label(7) == "odd"
