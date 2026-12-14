def classify(temp):
    tier = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
    return tier


for reading in (32, 20, 5):
    print(f"{reading} -> {classify(reading)}")
