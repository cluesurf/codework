# cython: language_level=3
cimport cython
from array import array
from cython.parallel cimport prange


@cython.boundscheck(False)
@cython.wraparound(False)
cpdef list parallel_square(list values):
    cdef Py_ssize_t count = len(values)
    cdef Py_ssize_t index
    cdef long[::1] inputs
    cdef long[::1] outputs
    if count == 0:
        return []
    inputs = array("l", values)
    outputs = array("l", [0] * count)
    for index in prange(count, nogil=True):
        outputs[index] = inputs[index] * inputs[index]
    return list(outputs)


print(parallel_square([1, 2, 3, 4, 5, 6]))
print(parallel_square([]))
