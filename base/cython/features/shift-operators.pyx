# cython: language_level=3
from libc.stdint cimport int32_t, uint32_t

cdef int32_t left_shifted = 3 << 2
cdef int32_t arithmetic_right = -16 >> 2
cdef uint32_t logical_right = (<uint32_t>(-16)) >> 2

assert left_shifted == 12
assert arithmetic_right == -4
assert logical_right == 1073741820
print(left_shifted, arithmetic_right, logical_right)
