def classify_score(score: int) -> str:
    match score:
        case 100:
            return "perfect"
        case n if 80 <= n <= 99:
            return "strong"
        case n if 60 <= n <= 79:
            return "passing"
        case _:
            return "retry"


for value in (100, 88, 65, 42):
    print(f"{value} -> {classify_score(value)}")
