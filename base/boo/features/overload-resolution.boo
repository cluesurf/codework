def describe(value as int) as string:
    return "int: $(value)"

def describe(value as string) as string:
    return "text: $(value)"

def describe(first as int, second as int) as string:
    return "pair: $(first + second)"

print(describe(42))    # int: 42
print(describe("hi"))  # text: hi
print(describe(3, 4))  # pair: 7
