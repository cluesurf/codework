# SageMath preparses integer division `/` into exact QQ Rational values.
total = 1/3 + 1/6
product = (2/3) * (9/4)

assert total == 1/2
assert product == 3/2
assert total.parent() is QQ
print(total, product)
