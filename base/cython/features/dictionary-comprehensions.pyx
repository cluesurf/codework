# cython: language_level=3

cpdef dict odd_squares(list numbers):
    cdef int value
    return {value: value * value for value in numbers if value % 2 != 0}


print(odd_squares([1, 2, 3, 4, 5]))
