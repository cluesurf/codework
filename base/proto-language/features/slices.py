from array import array

items = array("i", [10, 20, 30, 40, 50])
window = memoryview(items)[1:4]
total = sum(window)

assert list(window) == [20, 30, 40]
assert total == 90
print(list(window), total)
