# cython: language_level=3
from libc.stdlib cimport free, malloc


cpdef int sum_heap_array():
    cdef int* buffer = <int*>malloc(4 * sizeof(int))
    cdef int total = 0
    cdef Py_ssize_t index
    if buffer == NULL:
        raise MemoryError("failed to allocate heap array")
    try:
        buffer[0] = 5
        buffer[1] = 10
        buffer[2] = 15
        buffer[3] = 20
        for index in range(4):
            total += buffer[index]
        return total
    finally:
        free(buffer)
        buffer = NULL


print(sum_heap_array())
