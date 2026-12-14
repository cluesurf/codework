import triton
import triton.language as tl

def temp_tier(temp: int) -> str:
    tier = "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
    return tier
