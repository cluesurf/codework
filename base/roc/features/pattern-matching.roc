module [classify_score]

classify_score : I64 -> Str
classify_score = |score|
    when score is
        100 -> "perfect"
        n if n >= 80 && n <= 99 -> "strong"
        n if n >= 60 && n <= 79 -> "passing"
        _ -> "retry"

expect classify_score(100) == "perfect"
expect classify_score(88) == "strong"
expect classify_score(65) == "passing"
expect classify_score(42) == "retry"
