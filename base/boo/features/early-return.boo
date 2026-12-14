def firstEven(numbers as (int)) as int:
    for number in numbers:
        if number % 2 == 0:
            return number
    return -1

print(firstEven((1, 3, 8, 10)))  # 8
print(firstEven((1, 3, 5)))      # -1
