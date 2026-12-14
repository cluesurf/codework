// Return an anonymous closure capturing step from its enclosing scope
def make_adder(step: int):
    return fn(x: int): x + step

let add_five = make_adder(5)
assert add_five(7) == 12
print(add_five(7))
