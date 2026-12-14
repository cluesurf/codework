# cython: language_level=3
from libc.stdint cimport uint32_t

cdef union FloatBits:
    float f
    uint32_t bits


cpdef tuple inspect_float_bits(float number):
    cdef FloatBits raw
    raw.f = number
    return (raw.bits, sizeof(FloatBits))


bits, byte_size = inspect_float_bits(1.0)
print(f"0x{bits:08X}", byte_size)
