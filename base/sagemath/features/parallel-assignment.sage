def swap(first, second):
    first, second = second, first
    return (first, second)


a, b = 1, 2
a, b = b, a
assert (a, b) == (2, 1)
assert swap(1, 2) == (2, 1)
print(swap(1, 2))
