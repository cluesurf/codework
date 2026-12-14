fn apply_twice(operation: fn(Int) thin -> Int, value: Int) -> Int:
    return operation(operation(value))


fn add_three(value: Int) -> Int:
    return value + 3


fn double_value(value: Int) -> Int:
    return value * 2


fn main():
    print(apply_twice(add_three, 4))
    print(apply_twice(double_value, 3))
