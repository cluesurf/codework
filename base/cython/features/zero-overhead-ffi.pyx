# cython: language_level=3
from libc.math cimport hypot


cdef double native_hypot(double width, double height) noexcept nogil:
    return hypot(width, height)


cpdef double measure_diagonal(double width, double height):
    cdef double result
    with nogil:
        result = native_hypot(width, height)
    return result


print(measure_diagonal(3.0, 4.0))
print(measure_diagonal(5.0, 12.0))
