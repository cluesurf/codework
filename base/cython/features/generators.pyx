# cython: language_level=3
from itertools import islice


def fibonacci():
    cdef long current = 0
    cdef long following = 1
    while True:
        yield current
        current, following = following, current + following


print(list(islice(fibonacci(), 6)))
