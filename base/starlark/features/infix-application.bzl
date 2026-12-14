# Starlark provides built-in infix operators (%, ==, in, and, or) while named
# functions are invoked in prefix form.
def divides(left, right):
    return right % left == 0

print(divides(3, 12))  # True
print(divides(5, 12))  # False
