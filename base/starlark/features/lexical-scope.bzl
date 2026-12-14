BASE = 10

def add_base(x):
    return x + BASE

def call_with_local_base():
    BASE = 100
    return add_base(5) + (0 * BASE)

print(call_with_local_base())  # 15
