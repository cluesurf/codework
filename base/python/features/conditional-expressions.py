def classify(temp: int) -> str:
    tier = "hot" if temp >= 30 else "mild" if temp >= 15 else "cold"
    return tier


for sample in (32, 20, 5):
    print(f"{sample} -> {classify(sample)}")
