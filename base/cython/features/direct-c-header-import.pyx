# cython: language_level=3
from libc.math cimport sqrt


cpdef double square_root(double value):
    return sqrt(value)


print(square_root(81.0))
