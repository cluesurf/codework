# cython: language_level=3

cdef double complex first = 3.0 + 4.0j
cdef double complex second = 1.0 - 2.0j

cdef double complex total = first + second
cdef double complex product = first * second
cdef double magnitude = abs(first)

print(total, product, magnitude)
