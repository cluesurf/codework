module [is_weekend]

is_weekend : Str -> Bool
is_weekend = |day|
    when day is
        "Sat" | "Sun" -> Bool.true
        _ -> Bool.false

expect is_weekend("Sat") == Bool.true
expect is_weekend("Sun") == Bool.true
expect is_weekend("Mon") == Bool.false
