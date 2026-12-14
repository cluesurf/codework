def make_adder(step):
    return lambda value: value + step

ADD_FIVE = make_adder(5)
print(ADD_FIVE(7))         # 12
print(make_adder(10)(3))   # 13
