def divide_with_remainder(dividend: int, divisor: int) -> tuple[int, int]:
    return (dividend // divisor, dividend % divisor)


quotient, remainder = divide_with_remainder(17, 5)
print((quotient, remainder))
