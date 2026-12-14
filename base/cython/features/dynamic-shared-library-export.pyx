# cython: language_level=3
from libc.stdint cimport int32_t

# Compile into a shared library exposing C symbol multiplyValues:
#   cython -3 multiply.pyx
#   cc -O2 -shared -fPIC multiply.c -o libmultiply.so $(python3-config --includes)
cdef public int32_t multiplyValues(int32_t first, int32_t second) noexcept nogil:
    return first * second


cpdef int32_t call_multiply(int32_t first, int32_t second):
    return multiplyValues(first, second)


print(call_multiply(6, 7))
