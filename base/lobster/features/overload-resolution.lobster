// Overload functions by parameter type and arity
def describe(value: int) -> string:
    return "int: " + string(value)

def describe(value: string) -> string:
    return "text: " + value

def describe(first: int, second: int) -> string:
    return "pair: " + string(first + second)

print(describe(7))
print(describe("hi"))
print(describe(3, 4))
