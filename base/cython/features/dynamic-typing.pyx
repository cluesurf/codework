# cython: language_level=3

def dynamic_sequence():
    cdef object slot = 10
    first_result = slot + 5
    slot = "ten"
    second_result = len(slot)
    return [first_result, second_result]


print(dynamic_sequence())
