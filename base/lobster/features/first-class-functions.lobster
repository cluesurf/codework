// Store functions in a vector and apply each in sequence
def add_one(x: int) -> int:
    return x + 1

def square(x: int) -> int:
    return x * x

let ops = [fn(x: int): add_one(x), fn(x: int): square(x)]
var value = 3
for(ops) op:
    value = op(value)

assert value == 16
print(value)
