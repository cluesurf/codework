def lookup_updated_score(name: str) -> int:
    scores: dict[str, int] = {"ada": 95, "lin": 88, "sam": 91}
    scores["lin"] = 92
    return scores[name]


print(lookup_updated_score("lin"))
print(lookup_updated_score("ada"))
