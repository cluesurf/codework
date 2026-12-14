def classify_score(score: int) -> str:
    match score:
        case 100:
            return "perfect"
        case s if 80 <= s <= 99:
            return "strong"
        case s if 60 <= s <= 79:
            return "passing"
        case _:
            return "retry"


assert classify_score(100) == "perfect"
assert classify_score(88) == "strong"
assert classify_score(65) == "passing"
assert classify_score(42) == "retry"
