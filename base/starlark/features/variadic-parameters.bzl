def sum_all(*values):
    total = 0
    for value in values:
        total += value
    return total

print(sum_all(1, 2, 3, 4))  # 10
print(sum_all())            # 0
