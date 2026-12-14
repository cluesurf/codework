# cython: language_level=3

cpdef int add_one(int value):
    return value + 1


cpdef int square(int value):
    return value * value


cpdef int apply_all(list operations, int initial):
    cdef int current = initial
    for operation in operations:
        current = operation(current)
    return current


print(apply_all([add_one, square], 3))
