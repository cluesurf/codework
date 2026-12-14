# cython: language_level=3

cpdef int halvings(int value):
    cdef int steps = 0
    while value > 1:
        value //= 2
        steps += 1
    return steps


print(halvings(16))
print(halvings(1))
