// Left shift, arithmetic right shift, and 32-bit logical right shift
let shifted_left = 3 << 2
let arith_right = -16 >> 2
let logical_right = (-16 & 0xFFFFFFFF) >> 2

assert shifted_left == 12
assert arith_right == -4
assert logical_right == 1073741820
print([shifted_left, arith_right, logical_right])
