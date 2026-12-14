from functools import wraps

history = []


def trace_calls(function):
    @wraps(function)
    def wrapper(value):
        history.append(value)
        return function(value)

    return wrapper


@trace_calls
def triple(number):
    return number * 3


assert triple(4) == 12 and history == [4]
assert triple(7) == 21 and history == [4, 7]
print(triple(4), triple(7), history)
