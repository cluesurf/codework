def sum_pair(a: int, b: int) -> int:
    left = a + 1
    right = b + 1
    return left + right


assert sum_pair(3, 4) == 9
assert sum_pair(0, 0) == 2
print(sum_pair(3, 4), sum_pair(0, 0))
