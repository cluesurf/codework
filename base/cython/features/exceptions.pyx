# cython: language_level=3

cpdef int parse_positive(str text) except? -1:
    cdef int value = int(text)
    if value <= 0:
        raise ValueError(f"expected positive integer, got {value}")
    return value


cpdef int safe_positive(str text):
    try:
        return parse_positive(text)
    except ValueError:
        return 0


print(safe_positive("12"))
print(safe_positive("-4"))
