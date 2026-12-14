def applyTwice(transform as callable(int) as int, value as int) as int:
    return transform(transform(value))

print(applyTwice({ x as int | x + 3 }, 4))  # 10
print(applyTwice({ x as int | x * 2 }, 3))  # 12
