def apply_twice(transform, value):
    return transform(transform(value))


added = apply_twice(lambda x: x + 3, 4)
doubled = apply_twice(lambda x: x * 2, 3)

assert added == 10
assert doubled == 12
print(added, doubled)
