# cython: language_level=3

cdef bytes magic = b"PNG\x0a"
cdef list octets = list(magic)

print(octets)
print(len(magic))
