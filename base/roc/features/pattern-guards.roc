module [compare_pair]

compare_pair : (I64, I64) -> Str
compare_pair = |pair|
    when pair is
        (x, y) if x == y -> "equal"
        (x, y) if x > y -> "greater"
        _ -> "less"

expect compare_pair((3, 3)) == "equal"
expect compare_pair((5, 2)) == "greater"
expect compare_pair((1, 4)) == "less"
