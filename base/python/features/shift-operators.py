left_shifted = 3 << 2
arithmetic_right = -16 >> 2
logical_right_32 = (-16 & 0xFFFFFFFF) >> 2

assert left_shifted == 12
assert arithmetic_right == -4
assert logical_right_32 == 1073741820

print(left_shifted, arithmetic_right, logical_right_32)
