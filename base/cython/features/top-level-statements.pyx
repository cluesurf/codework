# cython: language_level=3
# Top-level statements run directly in order on import or via cython --embed.

cdef int left = 6
cdef int right = 7
cdef int total = left * right
print(total)
