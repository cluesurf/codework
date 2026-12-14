def factorial(n):
    result = 1
    for factor in range(2, n + 1):
        result *= factor
    return result


power_of_two = 2 ** 100
fact_30 = factorial(30)

print(power_of_two)
print(fact_30)
