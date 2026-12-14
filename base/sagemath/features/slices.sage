from array import array

# memoryview borrows a contiguous middle slice with zero element copies.
items = array("q", [10, 20, 30, 40, 50])
middle = memoryview(items)[1:4]

assert list(middle) == [20, 30, 40]
assert sum(middle) == 90
print(list(middle), sum(middle))
