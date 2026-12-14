import taichi as ti

ti.init(arch=ti.cpu)
history: list[int] = []

def trace_calls(fn):
    def wrapper(x: int) -> int:
        history.append(x)
        return fn(x)
    return wrapper

@trace_calls
def triple(x: int) -> int:
    return x * 3

print(triple(4), triple(7), history)
