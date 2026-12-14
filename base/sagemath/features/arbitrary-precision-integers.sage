# SageMath preparses integer literals to arbitrary-precision GMP Integers
# and maps `^` to exponentiation.
power = 2^100
fact = factorial(30)

assert power == 1267650600228229401496703205376
assert fact == 265252859812191058636308480000000
print(power)
print(fact)
