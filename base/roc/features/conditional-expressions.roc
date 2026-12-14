module [classify]

classify : I64 -> Str
classify = |temp|
    tier =
        if temp >= 30 then
            "hot"
        else if temp >= 15 then
            "mild"
        else
            "cold"
    tier

expect classify(32) == "hot"
expect classify(20) == "mild"
expect classify(5) == "cold"
