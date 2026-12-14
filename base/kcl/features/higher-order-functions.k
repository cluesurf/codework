applyTwice = lambda operation, value: int -> int {
    operation(operation(value))
}

assert applyTwice(lambda x: int -> int { x + 3 }, 4) == 10
assert applyTwice(lambda x: int -> int { x * 2 }, 3) == 12
