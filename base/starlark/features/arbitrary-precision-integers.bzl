def factorial(n):
    result = 1
    for factor in range(2, n + 1):
        result *= factor
    return result

TWO_TO_100 = 1 << 100
FACT_30 = factorial(30)
print(TWO_TO_100)  # 1267650600228229401496703205376
print(FACT_30)     # 265252859812191058636308480000000
