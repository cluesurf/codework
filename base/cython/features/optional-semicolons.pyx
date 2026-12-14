# cython: language_level=3

cpdef int sum_pair(int first, int second):
    cdef int left = first + 1
    cdef int right = second + 1
    return left + right


print(sum_pair(3, 4))
print(sum_pair(0, 0))
