# cython: language_level=3
from array import array


cpdef int sum_middle(int[::1] items):
    cdef int[::1] middle = items[1:4]
    cdef int total = 0
    cdef Py_ssize_t index
    for index in range(middle.shape[0]):
        total += middle[index]
    return total


data = array("i", [10, 20, 30, 40, 50])
print(sum_middle(data))
