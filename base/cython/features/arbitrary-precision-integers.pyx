# cython: language_level=3

def factorial(int limit):
    cdef object result = 1
    cdef int factor
    for factor in range(2, limit + 1):
        result *= factor
    return result


cdef object power_two = 2 ** 100
cdef object fact_thirty = factorial(30)

print(power_two)
print(fact_thirty)
