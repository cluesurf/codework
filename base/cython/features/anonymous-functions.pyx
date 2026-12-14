# cython: language_level=3

def make_adder(int step):
    return lambda value: value + step


add_five = make_adder(5)
print(add_five(7))
print(make_adder(10)(3))
