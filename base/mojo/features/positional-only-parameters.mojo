fn clamp(value: Int, /, low: Int, high: Int) -> Int:
    if value < low:
        return low
    if value > high:
        return high
    return value


fn main():
    print(clamp(15, low=0, high=10))
    # clamp(value=15, low=0, high=10) fails at compile time because value is positional-only.
