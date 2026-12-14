# cython: language_level=3

cpdef int sum_positive(list items):
    cdef int total = 0
    cdef int item
    for item in items:
        if item < 0:
            continue
        total += item
    return total


print(sum_positive([3, -1, 4, -2, 5]))
print(sum_positive([-5, -1]))
