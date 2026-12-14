# cython: language_level=3

cpdef str display_name(str nickname):
    if nickname is None:
        return "guest"
    return nickname


cdef str nickname = None
print(display_name(nickname))
print(display_name("Ada"))
