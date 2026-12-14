from std.collections import List


fn add_one(value: Int) -> Int:
    return value + 1


fn square(value: Int) -> Int:
    return value * value


fn apply_all(operations: List[fn(Int) thin -> Int], start: Int) -> Int:
    var current = start
    for operation in operations:
        current = operation(current)
    return current


fn main():
    var steps: List[fn(Int) thin -> Int] = [add_one, square]
    print(apply_all(steps, 3))
