# cython: language_level=3

cdef int binary_value = 0b101010
cdef int octal_value = 0o52
cdef int hex_value = 0x2A

print(binary_value == octal_value == hex_value == 42)
print(binary_value, octal_value, hex_value)
