module [add_one, square, apply_all]

add_one : I64 -> I64
add_one = |n| n + 1

square : I64 -> I64
square = |n| n * n

apply_all : List (I64 -> I64), I64 -> I64
apply_all = |ops, initial|
    List.walk(ops, initial, |acc, op| op(acc))

expect apply_all([add_one, square], 3) == 16
