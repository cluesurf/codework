# cython: language_level=3

cdef class Rectangle:
    cdef readonly double width
    cdef readonly double height
    cdef readonly double area

    def __init__(self, double width, double height):
        if width <= 0 or height <= 0:
            raise ValueError("width and height must be positive")
        self.width = width
        self.height = height
        self.area = width * height


rect = Rectangle(3, 6)
print(rect.width, rect.height, rect.area)
try:
    Rectangle(-1, 4)
except ValueError as error:
    print(error)
