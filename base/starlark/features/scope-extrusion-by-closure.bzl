def make_adder(offset):
    return lambda value: value + offset

ADD_SEVEN = make_adder(7)
ADD_TEN = make_adder(10)
print(ADD_SEVEN(5), ADD_TEN(5))  # 12 15
