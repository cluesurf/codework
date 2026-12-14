# cython: language_level=3

cpdef Py_ssize_t unique_tag_count():
    cdef set tags = {"red", "blue", "red", "green"}
    return len(tags)


print(unique_tag_count())
