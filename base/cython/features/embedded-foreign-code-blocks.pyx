# cython: language_level=3

cdef extern from *:
    """
    static int add_fast_c(int first, int second) {
        return first + second;
    }
    """
    int add_fast_c(int first, int second) noexcept nogil


cpdef int add_fast(int first, int second):
    return add_fast_c(first, second)


print(add_fast(7, 5))
print(add_fast(-3, 9))
