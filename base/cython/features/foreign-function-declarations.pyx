# cython: language_level=3

cdef extern from "stdlib.h":
    int c_abs "abs"(int value) noexcept nogil


cpdef int absolute_value(int value):
    return c_abs(value)


print(absolute_value(-42))
print(absolute_value(17))
