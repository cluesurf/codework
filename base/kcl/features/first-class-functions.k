addOne = lambda x: int -> int {
    x + 1
}

square = lambda x: int -> int {
    x * x
}

applyStep = lambda operations: [any], index: int, value: int -> int {
    value if index >= len(operations) else applyStep(operations, index + 1, operations[index](value))
}

applyAll = lambda operations: [any], initial: int -> int {
    applyStep(operations, 0, initial)
}

pipeline = [addOne, square]
assert applyAll(pipeline, 3) == 16
