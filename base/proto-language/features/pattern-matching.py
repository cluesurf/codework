def classify_score(score: int) -> str:
    match score:
        case 100:
            return "perfect"
        case value if 80 <= value <= 99:
            return "strong"
        case value if 60 <= value <= 79:
            return "passing"
        case _:
            return "retry"


results = [classify_score(s) for s in (100, 88, 65, 42)]
assert results == ["perfect", "strong", "passing", "retry"]
print(results)
