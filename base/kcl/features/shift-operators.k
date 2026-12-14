leftShift: int = 3 << 2
arithmeticRight: int = -16 >> 2
logicalRight32: int = (-16 & 0xFFFFFFFF) >> 2

assert leftShift == 12
assert arithmeticRight == -4
assert logicalRight32 == 1073741820
