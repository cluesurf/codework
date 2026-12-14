# cython: language_level=3

cdef long right_assoc = 2 ** 3 ** 2
cdef long negated_power = -2 ** 2
cdef long three_to_fourth = 3 ** 4

assert right_assoc == 512
assert negated_power == -4
assert three_to_fourth == 81
print(right_assoc, negated_power, three_to_fourth)
