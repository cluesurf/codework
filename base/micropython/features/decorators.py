history = []


def trace_calls(fn):
    def wrapper(value):
        history.append(value)
        return fn(value)

    return wrapper


@trace_calls
def triple(x):
    return x * 3


print(triple(4), history)
print(triple(7), history)
