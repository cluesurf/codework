// Return quotient and remainder directly as multiple results
def divmod(dividend: int, divisor: int):
    return dividend / divisor, dividend % divisor

let quotient, remainder = divmod(17, 5)
assert quotient == 3 and remainder == 2
print([quotient, remainder])
