# Static type checkers infer local variable types from their initializers.
def sum_doubled() -> int:
    numbers = [1, 2, 3]
    doubled = [n * 2 for n in numbers]
    total = sum(doubled)
    return total


print(sum_doubled())
