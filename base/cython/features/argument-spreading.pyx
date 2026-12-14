# cython: language_level=3

cpdef int sum_three(int first, int second, int third):
    return first + second + third


numbers = [4, 5, 6]
print(sum_three(*numbers))
print(sum_three(*[10, -3, 2]))
