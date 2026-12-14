readAt = lambda numbers: [int], index: int -> int {
    numbers[index]
}

values = [10, 20, 30]
assert readAt(values, 2) == 30
# readAt(values, 5)  # runtime error: list index out of range
