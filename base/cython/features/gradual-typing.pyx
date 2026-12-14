# cython: language_level=3

def load_raw(bint flag):
    return 21 if flag else "bad"


cpdef int double_count(int count):
    return count * 2


print(double_count(load_raw(True)))
try:
    double_count(load_raw(False))
except TypeError as error:
    print(error)
