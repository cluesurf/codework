# cython: language_level=3
from libc.math cimport fabs

ctypedef (double, double) Point2D


cpdef double manhattan(Point2D point):
    return fabs(point[0]) + fabs(point[1])


print(manhattan((3.0, 4.0)))
