from array import array

items = array("i", [10, 20, 30, 40, 50])
middle = memoryview(items)[1:4]

print(list(middle))
print(sum(middle))
