# cython: language_level=3

cdef class Point:
    cdef public int x
    cdef public int y

    def __cinit__(self, int x, int y):
        self.x = x
        self.y = y

    def __iter__(self):
        return iter((self.x, self.y))


point = Point(3, 4)
x, y = point
name, score = ("Ada", 42)

print(x, y)
print(name, score)
