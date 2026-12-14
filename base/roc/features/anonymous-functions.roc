module [make_adder]

make_adder : I64 -> (I64 -> I64)
make_adder = |step|
    |value| value + step

add_five : I64 -> I64
add_five = make_adder(5)

expect add_five(7) == 12
expect make_adder(10)(3) == 13
