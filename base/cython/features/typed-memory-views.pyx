# cython: language_level=3
cimport cython
from array import array


@cython.boundscheck(False)
@cython.wraparound(False)
cpdef double sum_view(const double[::1] buffer):
    cdef Py_ssize_t index
    cdef Py_ssize_t length = buffer.shape[0]
    cdef double total = 0.0
    for index in range(length):
        total += buffer[index]
    return total


raw = array("d", [1.5, 2.5, 3.0, 4.0])
print(sum_view(raw))
