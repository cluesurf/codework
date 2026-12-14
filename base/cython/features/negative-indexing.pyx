# cython: language_level=3

cpdef tuple tail_pair(list items):
    return (items[-1], items[-2])


print(tail_pair([10, 20, 30, 40, 50]))
