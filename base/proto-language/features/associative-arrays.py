scores = {"ada": 95, "lin": 88, "sam": 91}
scores["lin"] = 92


def lookup_updated_score(name: str) -> int:
    return scores[name]


assert lookup_updated_score("lin") == 92
assert lookup_updated_score("ada") == 95
print(lookup_updated_score("lin"), lookup_updated_score("ada"))
