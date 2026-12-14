# cython: language_level=3

cpdef int apply_twice(object transform, int value):
    return transform(transform(value))


print(apply_twice(lambda value: value + 3, 4))
print(apply_twice(lambda value: value * 2, 3))
