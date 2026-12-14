def sumPositive(items as (int)) as int:
    total = 0
    for item in items:
        if item < 0:
            continue
        total += item
    return total

print(sumPositive((3, -1, 4, -2, 5)))  # 12
print(sumPositive((-5, -1)))           # 0
