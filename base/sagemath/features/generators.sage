from itertools import islice


def fibonacci():
    current, following = 0, 1
    while True:
        yield current
        current, following = following, current + following


def take(count, stream):
    return list(islice(stream, count))


first_six = take(6, fibonacci())
assert first_six == [0, 1, 1, 2, 3, 5]
print(first_six)
