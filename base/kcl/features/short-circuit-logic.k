safeDivides = lambda divisor: int, dividend: int -> bool {
    divisor != 0 and (dividend % divisor == 0)
}

# `or` skips evaluating the right operand once the left operand is True.
shortCircuited: bool = True or (1 // 0 == 0)

assert safeDivides(0, 10) == False
assert safeDivides(5, 10) == True
assert shortCircuited == True
