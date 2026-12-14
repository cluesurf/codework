def clamp(value: int, /, low: int, high: int) -> int:
    return max(low, min(value, high))


print(clamp(15, low=0, high=10))
try:
    clamp(value=15, low=0, high=10)  # type: ignore[call-arg]
except TypeError as error:
    print(f"rejected: {error}")
