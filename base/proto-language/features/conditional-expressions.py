def classify(temperature: int) -> str:
    tier = "hot" if temperature >= 30 else ("mild" if temperature >= 15 else "cold")
    return tier


assert classify(32) == "hot"
assert classify(20) == "mild"
assert classify(5) == "cold"
print(classify(32), classify(20), classify(5))
