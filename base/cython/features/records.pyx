# cython: language_level=3

cdef class Book:
    cdef readonly str title
    cdef readonly int pages

    def __cinit__(self, str title, int pages):
        self.title = title
        self.pages = pages

    cpdef str summary(self):
        return f"{self.title} ({self.pages} pages)"


book = Book("SICP", 657)
print(book.summary())
