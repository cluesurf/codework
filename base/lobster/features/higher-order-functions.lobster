// Pass a function value to a higher-order combinator
def apply_twice(f, value: int) -> int:
    return f(f(value))

let result = apply_twice(fn(x: int): x + 3, 4)
assert result == 10
print(result)
