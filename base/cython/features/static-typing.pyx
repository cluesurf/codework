# cython: language_level=3

cpdef long line_total(long unit_price, long quantity):
    return unit_price * quantity


print(line_total(15, 3))
