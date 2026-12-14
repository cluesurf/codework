def in_range(score):
    return 0 < score <= 100


assert in_range(50) is True
assert in_range(0) is False
assert in_range(100) is True
for score in (50, 0, 100):
    print(f"{score} -> {in_range(score)}")
