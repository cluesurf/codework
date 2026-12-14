module [classify_sign]

classify_sign : I64 -> Str
classify_sign = |n|
    if n > 0 then
        "positive"
    else if n == 0 then
        "zero"
    else
        "negative"

expect classify_sign(5) == "positive"
expect classify_sign(0) == "zero"
expect classify_sign(-2) == "negative"
