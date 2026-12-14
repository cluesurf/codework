# cython: language_level=3

cdef str address = """Line 1
Line 2"""

lines = address.splitlines()
print(len(lines))
print(lines)
