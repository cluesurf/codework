def in_range(score: int) -> bool:
    return 0 < score <= 100


for sample in (50, 0, 100):
    print(f"in_range({sample}) -> {in_range(sample)}")
