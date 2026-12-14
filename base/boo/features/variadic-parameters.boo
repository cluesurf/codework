def sumAll(*values as (int)) as int:
    total = 0
    for value in values:
        total += value
    return total

print(sumAll(1, 2, 3, 4))  # 10
print(sumAll())            # 0
