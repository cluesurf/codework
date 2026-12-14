# pragma version ^0.4.0

@external
@pure
def temperature_tier(temp: int256) -> String[8]:
    tier: String[8] = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
    return tier
