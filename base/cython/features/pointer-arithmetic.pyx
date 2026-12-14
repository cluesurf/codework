# cython: language_level=3
from cython.operator cimport dereference


cpdef tuple pointer_offsets():
    cdef int[4] values = [10, 20, 30, 40]
    cdef int* ptr = &values[0]
    cdef int third_element = dereference(ptr + 2)
    cdef Py_ssize_t distance = (ptr + 3) - ptr
    return (third_element, distance)


print(pointer_offsets())
