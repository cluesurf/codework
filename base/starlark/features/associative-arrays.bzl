def lookup_updated_score(name):
    scores = {"ada": 95, "lin": 88, "sam": 91}
    scores["lin"] = 92
    return scores[name]

print(lookup_updated_score("lin"), lookup_updated_score("ada"))  # 92 95
