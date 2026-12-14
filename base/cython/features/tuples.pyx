# cython: language_level=3

cdef tuple record = ("Ada", 1843)
cdef str name = record[0]
cdef int year = record[1]

print(name)
print(year)
