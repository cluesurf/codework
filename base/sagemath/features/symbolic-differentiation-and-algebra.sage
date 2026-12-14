# SageMath's symbolic ring differentiates and simplifies expressions analytically.
x = var("x")
polynomial = x^3 + 2 * x^2 - 5 * x + 1
polynomial_derivative = simplify(diff(polynomial, x))
product_derivative = simplify(diff(sin(x) * x, x))

assert bool(polynomial_derivative == 3 * x^2 + 4 * x - 5)
assert bool(product_derivative == sin(x) + x * cos(x))
print(polynomial_derivative)
print(product_derivative)
