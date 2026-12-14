# cython: language_level=3

cpdef Py_ssize_t total_chars(object words):
    cdef Py_ssize_t total = 0
    cdef str word
    for word in words:
        total += len(word)
    return total


print(total_chars(["ant", "bear", "cat"]))
print(total_chars([]))
