# cython: language_level=3

cpdef int update_score():
    cdef int score = 10
    score = score + 15
    score = 40
    return score


print(update_score())
