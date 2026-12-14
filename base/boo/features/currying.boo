def multiply(first as int) as callable(int) as int:
    return { second as int | first * second }

timesTwo = multiply(2)
print(timesTwo(9))     # 18
print(multiply(2)(9))  # 18
