base = 10


def add_base(value):
    return value + base


def run_with_local_base():
    base = 100
    return add_base(5)


result = run_with_local_base()
assert result == 15
print(result)
