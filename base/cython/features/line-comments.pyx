# cython: language_level=3

# Return twice the input integer.
cpdef int double_value(int value):
    return value * 2  # Multiply by 2 using C integer arithmetic


print(double_value(6))
print(double_value(-3))
