base = 10


def add_base(x):
    return x + base


def invoke_with_shadow():
    base = 100
    return add_base(5)


print(invoke_with_shadow())
