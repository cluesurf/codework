history = []

def trace_calls(fn):
    def wrapped(x):
        history.append(x)
        return fn(x)
    return wrapped

@trace_calls
def triple(x):
    return x * 3

assert triple(4) == 12 and triple(7) == 21 and history == [4, 7]
