def temperature_tier(temp: int) -> str:
    tier = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
    return tier


assert temperature_tier(32) == "hot"
assert temperature_tier(22) == "mild"
assert temperature_tier(5) == "cold"
