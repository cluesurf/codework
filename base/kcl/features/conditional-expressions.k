classify = lambda temperature: int -> str {
    "hot" if temperature >= 30 else ("mild" if temperature >= 15 else "cold")
}

tier: str = classify(20)
assert classify(32) == "hot"
assert tier == "mild"
assert classify(5) == "cold"
