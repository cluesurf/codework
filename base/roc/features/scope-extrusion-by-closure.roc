module [make_adder]

make_adder : I64 -> (I64 -> I64)
make_adder = |offset|
    |value| value + offset

add_seven : I64 -> I64
add_seven = make_adder(7)

add_ten : I64 -> I64
add_ten = make_adder(10)

expect add_seven(5) == 12
expect add_ten(5) == 15
