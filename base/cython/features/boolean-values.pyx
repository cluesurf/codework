# cython: language_level=3

cdef bint is_ready = True
cdef bint has_error = False

cdef bint can_proceed = is_ready and not has_error
cdef bint fallback = has_error or (3 > 5)
cdef bint from_integer = 1

print(can_proceed)
print(fallback)
print(from_integer, type(True) is bool)
