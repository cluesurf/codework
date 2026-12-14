# cython: language_level=3
cimport cython


cpdef tuple floor_examples():
    cdef int positive = 7 // 2
    cdef int negative = -7 // 2
    cdef int both_negative = -7 // -2
    return (positive, negative, both_negative)


@cython.cdivision(True)
cpdef int truncated_c_div(int left, int right):
    return left // right


print(floor_examples())
print("truncated toward zero:", truncated_c_div(-7, 2))
