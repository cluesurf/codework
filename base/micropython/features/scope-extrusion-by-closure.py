def make_adder(offset):
    def add(value):
        return value + offset

    return add


add_seven = make_adder(7)
add_ten = make_adder(10)
print(add_seven(5))
print(add_ten(5))
