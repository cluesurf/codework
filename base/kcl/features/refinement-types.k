# KCL expresses refined integer domains via schema `check:` predicates.
schema NonZero:
    value: int
    check:
        value != 0, "divisor must be non-zero"

divide = lambda numerator: int, divisor: NonZero -> int {
    numerator // divisor.value
}

assert divide(20, NonZero { value = 4 }) == 5
# NonZero { value = 0 }  # fails schema refinement check
