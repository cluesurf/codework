# cython: language_level=3

cdef int base = 10


cpdef int add_base(int value):
    return value + base


cpdef int call_with_shadow():
    cdef int base = 100
    return add_base(5)


print(call_with_shadow())
