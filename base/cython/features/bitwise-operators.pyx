# cython: language_level=3

cdef unsigned int mask_a = 0b1100
cdef unsigned int mask_b = 0b1010

cdef unsigned int bit_and = mask_a & mask_b
cdef unsigned int bit_or = mask_a | mask_b
cdef unsigned int bit_xor = mask_a ^ mask_b
cdef unsigned int bit_not_a = (~mask_a) & 0b1111

print(bit_and, bit_or, bit_xor, bit_not_a)
