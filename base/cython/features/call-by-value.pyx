# cython: language_level=3

cpdef int add_ten_locally(int amount):
    amount = amount + 10
    return amount


cdef int price = 50
cdef int updated = add_ten_locally(price)
print(updated, price)
