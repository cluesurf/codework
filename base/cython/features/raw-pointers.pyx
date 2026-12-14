# cython: language_level=3

cpdef int write_through_pointer():
    cdef int count = 10
    cdef int* ptr = &count
    ptr[0] = 25
    return count


print(write_through_pointer())
