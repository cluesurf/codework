# cython: language_level=3

cpdef tuple swap(int first, int second):
    first, second = second, first
    return (first, second)


print(swap(1, 2))
