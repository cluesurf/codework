def sumDoubled() as int:
    numbers = (1, 2, 3)
    doubled = array(n * 2 for n in numbers)
    total = 0
    for value in doubled:
        total += value
    return total

print(sumDoubled())  # 12
