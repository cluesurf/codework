# cython: language_level=3
from array import array


cpdef tuple sum_zero_copy_slice():
    cdef object raw = array("i", [10, 20, 30, 40, 50])
    cdef int[::1] data = raw
    cdef int[::1] middle = data[1:4]
    cdef int total = 0
    cdef Py_ssize_t index
    cdef bint same_address
    for index in range(middle.shape[0]):
        total += middle[index]
    same_address = (&middle[0] == &data[1])
    return (total, same_address)


print(sum_zero_copy_slice())
