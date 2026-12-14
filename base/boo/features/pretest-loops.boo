def halvings(number as int) as int:
    steps = 0
    while number > 1:
        number /= 2
        steps += 1
    return steps

print(halvings(16))  # 4
print(halvings(1))   # 0
