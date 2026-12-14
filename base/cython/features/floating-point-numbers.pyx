# cython: language_level=3
cimport cython
from libc.math cimport isnan


cpdef double circle_area(double radius):
    return 3.141592653589793 * radius * radius


@cython.cdivision(True)
cpdef tuple special_floats():
    cdef double zero = 0.0
    cdef double positive_inf = 1.0 / zero
    cdef double not_a_number = zero / zero
    return (positive_inf, bool(isnan(not_a_number)), not_a_number != not_a_number)


print(circle_area(2.5))
print(special_floats())
