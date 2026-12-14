def classify(temp):
    tier = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
    return tier

print(classify(32), classify(20), classify(5))  # hot mild cold
