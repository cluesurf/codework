# cython: language_level=3
from libc.stdint cimport int8_t, int64_t, uint16_t

cdef int8_t small = 127
cdef uint16_t port = 65535
cdef int64_t counter = 1_000_000_000_000

print(f"int8_t: {small} ({sizeof(small)} byte)")
print(f"uint16_t: {port} ({sizeof(port)} bytes)")
print(f"int64_t: {counter} ({sizeof(counter)} bytes)")
