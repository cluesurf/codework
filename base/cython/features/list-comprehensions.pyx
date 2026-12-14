# cython: language_level=3

cpdef list even_squares(int limit):
    cdef int value
    return [value * value for value in range(1, limit + 1) if value % 2 == 0]


print(even_squares(10))
