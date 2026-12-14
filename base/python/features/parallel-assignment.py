def swap(a: int, b: int) -> tuple[int, int]:
    a, b = b, a
    return (a, b)


print(swap(1, 2))
