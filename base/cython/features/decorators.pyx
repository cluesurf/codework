# cython: language_level=3

history = []


def trace_calls(fn):
    def wrapper(int value):
        history.append(value)
        return fn(value)
    return wrapper


@trace_calls
def triple(int value):
    return value * 3


print(triple(4), history)
print(triple(7), history)
