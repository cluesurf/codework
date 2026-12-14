def fibonacci():
    a, b = 0, 1
    while True:
        yield a
        a, b = b, a + b


def take(count, sequence):
    return [next(sequence) for _ in range(count)]


print(take(6, fibonacci()))
