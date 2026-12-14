def in_range(score):
    return 0 < score <= 100


for sample in (50, 0, 100, 101):
    print(f"{sample} -> {in_range(sample)}")
