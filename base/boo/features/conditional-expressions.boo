def classify(temperature as int) as string:
    tier = ("hot" if temperature >= 30 else ("mild" if temperature >= 15 else "cold"))
    return tier

print(classify(32))  # hot
print(classify(20))  # mild
print(classify(5))   # cold
