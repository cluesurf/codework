int left = 3 << 2
int arithmeticRight = -16 >> 2
int logicalRight = -16 >>> 2

assert left == 12
assert arithmeticRight == -4
assert logicalRight == 1073741820
println([left, arithmeticRight, logicalRight])
