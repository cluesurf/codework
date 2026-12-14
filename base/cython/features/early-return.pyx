# cython: language_level=3

cpdef int first_even(list numbers):
    cdef int value
    for value in numbers:
        if value % 2 == 0:
            return value
    return -1


print(first_even([1, 3, 8, 10]))
print(first_even([1, 3, 5]))
