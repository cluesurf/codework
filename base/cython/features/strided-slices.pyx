# cython: language_level=3

cpdef list every_second(list numbers):
    return numbers[1:7:2]


print(every_second([0, 1, 2, 3, 4, 5, 6, 7]))
