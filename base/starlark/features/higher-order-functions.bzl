def apply_twice(fn, value):
    return fn(fn(value))

print(apply_twice(lambda x: x + 3, 4))  # 10
print(apply_twice(lambda x: x * 2, 3))  # 12
