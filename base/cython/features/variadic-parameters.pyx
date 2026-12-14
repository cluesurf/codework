# cython: language_level=3

def sum_all(*values):
    cdef long total = 0
    cdef long value
    for value in values:
        total += value
    return total


print(sum_all(1, 2, 3, 4))
print(sum_all())
